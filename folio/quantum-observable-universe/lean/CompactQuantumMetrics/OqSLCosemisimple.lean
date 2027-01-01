import CompactQuantumMetrics.OqSLIntegral
import CompactQuantumMetrics.OqSLAntipodeSq
import MathlibExt.HopfIntegral

/-!
# `O_q(SL_k)` has an integral and its comodules are completely reducible

`K` is a field (`IsField K`) and `q` a unit such that no `q`-integer `1 + q² + ⋯ + q^(2(m-1))`, `m ≥ 1`,
is zero (`QIntNeZero`). That holds if `q²` is not a root of unity, and for `q = 1` in characteristic zero.
The condition is sufficient; it is not claimed to be necessary. The field has no order, and no `k`-th
root of `q` is used.

For every `k ≥ 1`:

* `existsUnique_isIntegral`: `O_q(SL_k)` has exactly one normalised integral.
* `exists_iSupIndep_simple`: every comodule is an internal direct sum of simple comodules.
* `eq_zero_of_integral_of_isField`: the pairing by the integral has no radical.
* `existsUnique_isIntegral_product`, `exists_iSupIndep_simple_product`: the same for
  `(O_q(SL_k) ⊗ O_p(SL_l)) ⊗ K[G]`, with a group `G` of charges.

Over a commutative ring the integral exists if the functions made from volume tensors split off
(`isIntegral`), and its pairing has no radical if `O_q(SL_k)` is free as a module (`eq_zero_of_integral`).
`bijective_antipode` holds over every commutative ring and for every unit `q`.
-/

set_option autoImplicit false

universe v

namespace QOU.AlgebraicSubstrate.OqMat

open Finset MathlibExt.HopfIntegral HopfAlgebra TensorProduct
open DualQuasiBialgebra (Coaction)

section Ring

variable {R : Type*} [CommRing R] {q : Rˣ} {n : ℕ}

/-- The square of the antipode scales every product of matrix coefficients by a power of `q`. -/
theorem antipode_antipode_strandProd : ∀ {M : ℕ} (c d : Fin M → Fin n),
    antipode R (antipode R (strandProd R q c d)) = ((∏ i, sqWeight q (c i) (d i) : Rˣ) : R) • strandProd R q c d
  | 0, c, d => by simp [strandProd]
  | M + 1, c, d => by
    have h : strandProd R q c d = slx R q n (c 0) (d 0) * strandProd R q (Fin.tail c) (Fin.tail d) := by
      rw [strandProd, List.ofFn_succ, List.prod_cons]; rfl
    rw [h, MathlibExt.HopfAntipodeAntimul.antipode_mul, MathlibExt.HopfAntipodeAntimul.antipode_mul,
      antipode_antipode_slx, antipode_antipode_strandProd, smul_mul_smul_comm, Fin.prod_univ_succ, Units.val_mul]
    rfl

/-- The antipode of `O_q(SL_n)` is bijective, over every commutative ring and for every unit `q`. -/
theorem bijective_antipode : Function.Bijective (antipode R : OqSL R q n →ₗ[R] OqSL R q n) := by
  have h : Function.Bijective ((antipode R : OqSL R q n →ₗ[R] OqSL R q n) ∘ₗ antipode R) :=
    bijective_of_span_eigenvectors _ (WordTower.span_strandProd q) (by
      rintro _ ⟨M, c, d, rfl⟩
      exact ⟨_, antipode_antipode_strandProd c d⟩)
  exact ⟨Function.Injective.of_comp (f := antipode R) h.1, Function.Surjective.of_comp (g := antipode R) h.2⟩

end Ring

section Splits

variable {R : Type*} [CommRing R] {q : Rˣ}

/-- **The integral of `O_q(SL_n)` exists** over a commutative ring over which the functions made from
volume tensors split off. -/
theorem isIntegral {N : ℕ} (h : WordTower.VolumeSplits R q N) : IsIntegral (WordTower.integral h) :=
  ⟨WordTower.integral_one _, WordTower.integral_left _, WordTower.integral_right _⟩

/-- **The pairing by an integral has no radical**, on either side, if `O_q(SL_n)` is free as a module. -/
theorem eq_zero_of_integral {k : ℕ} [hfree : Module.Free R (OqSL R q k)] {φ : OqSL R q k →ₗ[R] R} (hφ : IsIntegral φ)
    {a : OqSL R q k} (ha : (∀ b, φ (a * b) = 0) ∨ ∀ b, φ (b * a) = 0) : a = 0 :=
  ha.elim (eq_zero_of_mul_right (hfree := hfree) hφ bijective_antipode) (eq_zero_of_mul_left (hfree := hfree) hφ bijective_antipode)

variable (q) in
/-- No `q`-integer `1 + q² + ⋯ + q^(2(m-1))`, `m ≥ 1`, is zero. -/
def QIntNeZero : Prop := ∀ m : ℕ, 1 ≤ m → ∑ i ∈ range m, ((q : R) ^ 2) ^ i ≠ 0

/-- The condition holds if `q²` is not a root of unity. -/
theorem qIntNeZero_of_pow_ne_one (h : ∀ m : ℕ, 1 ≤ m → ((q : R) ^ 2) ^ m ≠ 1) : QIntNeZero q := fun m hm h0 =>
  h m hm (sub_eq_zero.1 (by rw [← geom_sum_mul, h0, zero_mul]))

/-- The condition holds at `q = 1` in characteristic zero. -/
theorem qIntNeZero_one [CharZero R] : QIntNeZero (1 : Rˣ) := fun m hm => by
  simpa using Nat.one_le_iff_ne_zero.1 hm

end Splits

/-! ### Over a field -/

section IsField

variable {K : Type*} [CommRing K] {q : Kˣ}

theorem QIntNeZero.volumeSplits (hK : IsField K) (h : QIntNeZero q) (N : ℕ) : WordTower.VolumeSplits K q N :=
  WordTower.volumeSplits_of_isField hK (fun _ k h2 _ => by
    obtain ⟨b, hb⟩ := hK.mul_inv_cancel (h k (one_le_two.trans h2))
    exact IsUnit.of_mul_eq_one b hb) N

/-- **The integral of `O_q(SL_k)` exists and is unique**, for every `k ≥ 1`. -/
theorem existsUnique_isIntegral (hK : IsField K) (h : QIntNeZero q) {k : ℕ} (hk : 1 ≤ k) :
    ∃! φ : OqSL K q k →ₗ[K] K, IsIntegral φ := by
  obtain ⟨N, rfl⟩ : ∃ N, k = N + 1 := ⟨k - 1, by omega⟩
  exact ⟨_, isIntegral (h.volumeSplits hK N), fun _ hφ => hφ.unique (isIntegral (h.volumeSplits hK N))⟩

theorem free_of_isField (hK : IsField K) (V : Type*) [AddCommGroup V] [Module K V] : Module.Free K V :=
  let _ := hK.toField
  Module.Free.of_divisionRing K V

theorem isSemisimpleModule_of_isField (hK : IsField K) (V : Type*) [AddCommGroup V] [Module K V] :
    IsSemisimpleModule K V :=
  let _ := hK.toField
  inferInstance

/-- **No radical**, over a field. -/
theorem eq_zero_of_integral_of_isField (hK : IsField K) {k : ℕ} {φ : OqSL K q k →ₗ[K] K} (hφ : IsIntegral φ)
    {a : OqSL K q k} (ha : (∀ b, φ (a * b) = 0) ∨ ∀ b, φ (b * a) = 0) : a = 0 :=
  have hf := free_of_isField hK (OqSL K q k)
  eq_zero_of_integral (hfree := hf) hφ ha

/-- **Complete reducibility.** Every comodule of `O_q(SL_k)`, of any dimension, is an internal direct sum
of simple comodules. -/
theorem exists_iSupIndep_simple (hK : IsField K) (h : QIntNeZero q) {k : ℕ} (hk : 1 ≤ k) {V : Type v}
    [AddCommGroup V] [Module K V] (A : Coaction K (OqSL K q k) V) :
    ∃ (ι : Type v) (W : ι → Submodule K V), (∀ i, IsSimpleStable A (W i)) ∧ iSupIndep W ∧ ⨆ i, W i = ⊤ := by
  obtain ⟨φ, hφ, -⟩ := existsUnique_isIntegral hK h hk
  have hf := free_of_isField hK (OqSL K q k)
  have := isSemisimpleModule_of_isField hK V
  exact MathlibExt.HopfIntegral.exists_iSupIndep_simple (hfree := hf) A hφ.one hφ.left

/-- **Products with charges.** For two degrees and a group `G` of charges, the Hopf algebra
`(O_q(SL_k) ⊗ O_p(SL_l)) ⊗ K[G]` has one integral, and its pairing has no radical. -/
theorem existsUnique_isIntegral_product (hK : IsField K) (h : QIntNeZero q) {p : Kˣ} (h' : QIntNeZero p)
    {k l : ℕ} (hk : 1 ≤ k) (hl : 1 ≤ l) (G : Type*) [Group G] :
    ∃! φ : (OqSL K q k ⊗[K] OqSL K p l) ⊗[K] MonoidAlgebra K G →ₗ[K] K, IsIntegral φ ∧
      ∀ a, ((∀ b, φ (a * b) = 0) ∨ ∀ b, φ (b * a) = 0) → a = 0 := by
  obtain ⟨φ, hφ, -⟩ := existsUnique_isIntegral hK h hk
  obtain ⟨ψ, hψ, -⟩ := existsUnique_isIntegral hK h' hl
  have hf := free_of_isField hK (OqSL K q k)
  have hf' := free_of_isField hK (OqSL K p l)
  exact MathlibExt.HopfIntegral.existsUnique_isIntegral_product (hfree := hf) (hfree' := hf') hφ hψ bijective_antipode bijective_antipode G

/-- **Complete reducibility with charges.** Every comodule of `(O_q(SL_k) ⊗ O_p(SL_l)) ⊗ K[G]` is an
internal direct sum of simple comodules. -/
theorem exists_iSupIndep_simple_product (hK : IsField K) (h : QIntNeZero q) {p : Kˣ} (h' : QIntNeZero p)
    {k l : ℕ} (hk : 1 ≤ k) (hl : 1 ≤ l) (G : Type*) [Group G] {V : Type v} [AddCommGroup V] [Module K V]
    (A : Coaction K ((OqSL K q k ⊗[K] OqSL K p l) ⊗[K] MonoidAlgebra K G) V) :
    ∃ (ι : Type v) (W : ι → Submodule K V), (∀ i, IsSimpleStable A (W i)) ∧ iSupIndep W ∧ ⨆ i, W i = ⊤ := by
  obtain ⟨φ, hφ, -⟩ := existsUnique_isIntegral hK h hk
  obtain ⟨ψ, hψ, -⟩ := existsUnique_isIntegral hK h' hl
  have hf := free_of_isField hK (OqSL K q k)
  have hf' := free_of_isField hK (OqSL K p l)
  have := isSemisimpleModule_of_isField hK V
  exact MathlibExt.HopfIntegral.exists_iSupIndep_simple_product (hfree := hf) (hfree' := hf') hφ hψ G A

end IsField

/-- The condition holds for `q = 64` over `ℚ`. -/
theorem qIntNeZero_sixtyFour : QIntNeZero (Units.mk0 (64 : ℚ) (by norm_num)) :=
  qIntNeZero_of_pow_ne_one fun m hm => (one_lt_pow₀ (by norm_num) (by omega)).ne'

/-- The instance `k = 3`, `q = 64` over `ℚ`. -/
theorem existsUnique_isIntegral_three :
    ∃! φ : OqSL ℚ (Units.mk0 (64 : ℚ) (by norm_num)) 3 →ₗ[ℚ] ℚ, IsIntegral φ :=
  existsUnique_isIntegral (Field.toIsField ℚ) qIntNeZero_sixtyFour (by norm_num)

end QOU.AlgebraicSubstrate.OqMat
