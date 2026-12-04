import QOU.MassTheory.MTower.SuqStates
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases

/-!
# Mass states, downstream: each scored observable as a state applied to an object (`[CommRing R]` / `[Field K]`)

Owner, 2026-12-01 (verbatim): *"push this viewpoint as far as poisisble (up and downstream ...
catefgridcal),... Scalar masses become states on that ring: "which trace" turns into "which state",
each forced by a named structural axiom: lean prove all assertions"*. Owner rule #10604: formalise
first; only reduce fittings. Audit: `docs/audits/2026-12-01-mass-states-downstream.md`.

Pure algebraic & field core (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/MassStatesDownstream.lean`
with **zero** `Real`, **zero** `HasSum`, **zero** `tsum`, and **zero** `noncomputable`:

* Reused from `QOU.MassTheory.MTower.SuqStates` (F12k in the corpus, #10635): `qi`,
  `multiplicative_state_forced`, `qdim_bridge`, `classical_dim`.
* **α_EM tree** (`em_tree_cg`): `[9][10] = Σ_{j<9} [2j+2]` over any `[CommRing R]`.
* **v_weak tree** (`ew_pair_cg`, `ew_half_is_state_ratio`, `ew_half_ne_markov`):
  `[4][6] = [3] + [5] + [7] + [9]` over `[CommRing R]`; `[2]/2 = qdim V₁ / dim V₁` over `[Field K]`,
  differing from `1` whenever `q ≠ 0, q ≠ 1` over `[Field K] [CharZero K]`.
* **Kaon ratio core** (`kaon_core_cg`) & **C1 normalisation** (`three_strand_qdim`) over `[CommRing R]`.
* **Proton F_Bor factor** (`bor_factor_poincare`, `bor_factor_inv_bar_frobenius`) over `[Field K]`.
* **Colour weights** (`colour_weight_gen` over `[CommRing R]`; `colour_weight_is_qdim_ratio`,
  `markov_level_independent`, `markov_isotypic_level`, `colour_weight_partial_sum` over `[Field K]`).
  The archimedean infinite-series evaluation `colour_weight_sum` (`HasSum` over `ℝ`) lives in
  `QOU/Transcendental/MassTheory/MTower/MassStatesDownstreamReal.lean`.
* **Charge** (`braid_character_generators_eq`, `braid_character_eq_writhe`): every homomorphism
  `B₃ → ℤ` is `c · writhe`.
-/

set_option autoImplicit false

namespace QOU.MTower.MassStatesDownstream

open QOU.MTower.SuqStates (qi qdim_bridge classical_dim multiplicative_state_forced)

section Ring

variable {R : Type*} [CommRing R]

lemma qi_add_two (δ : R) (n : ℕ) : qi δ (n + 2) = δ * qi δ (n + 1) - qi δ n := rfl

/-- Explicit low values, as polynomials in `δ`. -/
lemma qi_vals (δ : R) :
    qi δ 0 = 0 ∧ qi δ 1 = 1 ∧ qi δ 2 = δ ∧ qi δ 3 = δ ^ 2 - 1 ∧ qi δ 4 = δ ^ 3 - 2 * δ ∧
    qi δ 5 = δ ^ 4 - 3 * δ ^ 2 + 1 ∧ qi δ 6 = δ ^ 5 - 4 * δ ^ 3 + 3 * δ ∧
    qi δ 7 = δ ^ 6 - 5 * δ ^ 4 + 6 * δ ^ 2 - 1 ∧
    qi δ 8 = δ ^ 7 - 6 * δ ^ 5 + 10 * δ ^ 3 - 4 * δ ∧
    qi δ 9 = δ ^ 8 - 7 * δ ^ 6 + 15 * δ ^ 4 - 10 * δ ^ 2 + 1 ∧
    qi δ 10 = δ ^ 9 - 8 * δ ^ 7 + 21 * δ ^ 5 - 20 * δ ^ 3 + 5 * δ := by
  have h0 : qi δ 0 = 0 := rfl
  have h1 : qi δ 1 = 1 := rfl
  have h2 : qi δ 2 = δ := by rw [qi_add_two, h1, h0]; ring
  have h3 : qi δ 3 = δ ^ 2 - 1 := by rw [qi_add_two, h2, h1]; ring
  have h4 : qi δ 4 = δ ^ 3 - 2 * δ := by rw [qi_add_two, h3, h2]; ring
  have h5 : qi δ 5 = δ ^ 4 - 3 * δ ^ 2 + 1 := by rw [qi_add_two, h4, h3]; ring
  have h6 : qi δ 6 = δ ^ 5 - 4 * δ ^ 3 + 3 * δ := by rw [qi_add_two, h5, h4]; ring
  have h7 : qi δ 7 = δ ^ 6 - 5 * δ ^ 4 + 6 * δ ^ 2 - 1 := by rw [qi_add_two, h6, h5]; ring
  have h8 : qi δ 8 = δ ^ 7 - 6 * δ ^ 5 + 10 * δ ^ 3 - 4 * δ := by rw [qi_add_two, h7, h6]; ring
  have h9 : qi δ 9 = δ ^ 8 - 7 * δ ^ 6 + 15 * δ ^ 4 - 10 * δ ^ 2 + 1 := by
    rw [qi_add_two, h8, h7]; ring
  have h10 : qi δ 10 = δ ^ 9 - 8 * δ ^ 7 + 21 * δ ^ 5 - 20 * δ ^ 3 + 5 * δ := by
    rw [qi_add_two, h9, h8]; ring
  exact ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩

/-! ## Clebsch–Gordan expansions of the scored tree objects -/

/-- **α_EM tree.** `[9][10] = Σ_{j<9} [2j+2]`: `qdim(V₈ ⊗ V₉) = Σ_{j<9} qdim V_{2j+1}`. -/
theorem em_tree_cg (δ : R) :
    qi δ 9 * qi δ 10 = ∑ j ∈ Finset.range 9, qi δ (2 * j + 2) := by
  obtain ⟨-, -, h2, -, h4, -, h6, -, h8, h9, h10⟩ := qi_vals δ
  have h12 : qi δ 12 = δ * qi δ 11 - qi δ 10 := rfl
  have h11 : qi δ 11 = δ * qi δ 10 - qi δ 9 := rfl
  have h14 : qi δ 14 = δ * qi δ 13 - qi δ 12 := rfl
  have h13 : qi δ 13 = δ * qi δ 12 - qi δ 11 := rfl
  have h16 : qi δ 16 = δ * qi δ 15 - qi δ 14 := rfl
  have h15 : qi δ 15 = δ * qi δ 14 - qi δ 13 := rfl
  have h18 : qi δ 18 = δ * qi δ 17 - qi δ 16 := rfl
  have h17 : qi δ 17 = δ * qi δ 16 - qi δ 15 := rfl
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]
  norm_num
  rw [h18, h17, h16, h15, h14, h13, h12, h11, h10, h9, h8, h6, h4, h2]
  ring

/-- **v_weak tree, first pair.** `[4][6] = [3] + [5] + [7] + [9]`: `V₃ ⊗ V₅ = V₂ ⊕ V₄ ⊕ V₆ ⊕ V₈`. -/
theorem ew_pair_cg (δ : R) : qi δ 4 * qi δ 6 = qi δ 3 + qi δ 5 + qi δ 7 + qi δ 9 := by
  obtain ⟨-, -, -, h3, h4, h5, h6, h7, -, h9, -⟩ := qi_vals δ
  rw [h3, h4, h5, h6, h7, h9]; ring

/-- **Kaon core.** `[3][4] = [2] + [4] + [6]`: `V₂ ⊗ V₃ = V₁ ⊕ V₃ ⊕ V₅`. -/
theorem kaon_core_cg (δ : R) : qi δ 3 * qi δ 4 = qi δ 2 + qi δ 4 + qi δ 6 := by
  obtain ⟨-, -, h2, h3, h4, -, h6, -⟩ := qi_vals δ
  rw [h2, h3, h4, h6]; ring

/-- **C1 normalisation.** `[2]³ = [4] + 2[2]`: `V₁^{⊗3} = V₃ ⊕ 2 V₁`. -/
theorem three_strand_qdim (δ : R) : qi δ 2 ^ 3 = qi δ 4 + 2 * qi δ 2 := by
  obtain ⟨-, -, h2, -, h4, -⟩ := qi_vals δ
  rw [h2, h4]; ring

/-! ## Colour weights of the colour-fidelity tower -/

/-- The finite generating-function identity behind `Σ w_k`:
`(1 − δt + t²) Σ_{k<N} [k+1] t^k = 1 − [N+1] t^N + [N] t^{N+1}`. -/
theorem colour_weight_gen (δ t : R) (N : ℕ) :
    (1 - δ * t + t ^ 2) * ∑ k ∈ Finset.range N, qi δ (k + 1) * t ^ k =
      1 - qi δ (N + 1) * t ^ N + qi δ N * t ^ (N + 1) := by
  induction N with
  | zero => simp [qi]
  | succ N ih =>
    rw [Finset.sum_range_succ, mul_add, ih, show N + 1 + 1 = N + 2 from rfl, qi_add_two]
    ring

/-- Denominator-free homogeneous Chebyshev sequence `U_n(A, B)` over `[CommRing R]`
for rational `[2]_q = A / B` (`A = p² + r²`, `B = p r` when `q = p / r`):
`U_0 = 0`, `U_1 = 1`, `U_{n+2} = A · U_{n+1} − B² · U_n`. -/
def qiHomog (A B : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => A * qiHomog A B (n + 1) - B ^ 2 * qiHomog A B n

lemma qiHomog_add_two (A B : R) (n : ℕ) :
    qiHomog A B (n + 2) = A * qiHomog A B (n + 1) - B ^ 2 * qiHomog A B n := rfl

/-- **Cleared `[CommRing R]` colour-weight partial-sum identity (`qiHomog_colour_weight_cleared`):**
`B² · ∑_{k < N} U_{k+1}(A, B) · A^{N - k} = A² · (A^N − U_{N+1}(A, B)) + A · B² · U_N(A, B)`. -/
theorem qiHomog_colour_weight_cleared (A B : R) (N : ℕ) :
    B ^ 2 * (∑ k ∈ Finset.range N, qiHomog A B (k + 1) * A ^ (N - k)) =
      A ^ 2 * (A ^ N - qiHomog A B (N + 1)) + A * B ^ 2 * qiHomog A B N := by
  induction N with
  | zero => simp [qiHomog]
  | succ N ih =>
    have hsplit : ∑ k ∈ Finset.range (N + 1), qiHomog A B (k + 1) * A ^ (N + 1 - k) =
        A * (∑ k ∈ Finset.range N, qiHomog A B (k + 1) * A ^ (N - k)) +
          qiHomog A B (N + 1) * A := by
      rw [Finset.sum_range_succ, Nat.add_sub_cancel_left, pow_one, Finset.mul_sum]
      congr 1
      refine Finset.sum_congr rfl fun k hk => ?_
      rw [Finset.mem_range] at hk
      rw [show N + 1 - k = (N - k) + 1 by omega, pow_succ]
      ring
    rw [hsplit, mul_add, show N + 1 + 1 = N + 2 from rfl, qiHomog_add_two, pow_succ A N]
    linear_combination A * ih

end Ring

section Field

variable {K : Type*} [Field K]

/-- **Colour weight = Markov state of `P_k`.** `w_k = [k+1]/[2]^k = qdim V_k / qdim(V₁)^k`. -/
theorem colour_weight_is_qdim_ratio (q : K) (hq : q ≠ 0) (hd : q - q⁻¹ ≠ 0) (k : ℕ) :
    qi (q + q⁻¹) (k + 1) / qi (q + q⁻¹) 2 ^ k =
      ((q ^ (k + 1) - (q ^ (k + 1))⁻¹) / (q - q⁻¹)) / (q + q⁻¹) ^ k := by
  have hb := qdim_bridge (Units.mk0 q hq) (isUnit_iff_ne_zero.mpr (by simpa using hd)) (k + 1)
  simp only [Units.val_inv_eq_inv_val, Units.val_mk0, Ring.inverse_eq_inv'] at hb
  rw [hb, (qi_vals (q + q⁻¹)).2.2.1, inv_pow, div_eq_mul_inv _ (q - q⁻¹)]

/-- **Level independence.** The normalised Markov value of `P_k ⊗ 1` (one more strand) equals that
of `P_k`: `qdim(V_k) δ / δ^{k+1} = qdim(V_k)/δ^k`. -/
theorem markov_level_independent (δ x : K) (hδ : δ ≠ 0) (k : ℕ) :
    x * δ / δ ^ (k + 1) = x / δ ^ k := by
  rw [pow_succ]; field_simp

/-- **Realisation level matters for an isotypic copy.** A minimal idempotent of the `V_k` block in
`TL_{k+2j}` has normalised Markov value `qdim V_k / δ^{k+2j}`, i.e. `w_k / δ^{2j}`. So `w_k` is the
Markov state evaluated at the first appearance `j = 0` (the ruled one-row choice). -/
theorem markov_isotypic_level (δ x : K) (hδ : δ ≠ 0) (k j : ℕ) :
    x / δ ^ (k + 2 * j) = (x / δ ^ k) / (δ ^ 2) ^ j := by
  rw [pow_add, pow_mul]; field_simp

/-- **Finite partial sum of the colour weights.**
`Σ_{k<N} [k+1]/δ^k = δ² (1 − [N+1]/δ^N + [N]/δ^{N+1})`. -/
theorem colour_weight_partial_sum (δ : K) (hδ : δ ≠ 0) (N : ℕ) :
    ∑ k ∈ Finset.range N, qi δ (k + 1) / δ ^ k =
      δ ^ 2 * (1 - qi δ (N + 1) / δ ^ N + qi δ N / δ ^ (N + 1)) := by
  have g := colour_weight_gen δ δ⁻¹ N
  have e : (1 : K) - δ * δ⁻¹ + δ⁻¹ ^ 2 = (δ ^ 2)⁻¹ := by field_simp; ring
  rw [e] at g
  have s : ∑ k ∈ Finset.range N, qi δ (k + 1) / δ ^ k =
      ∑ k ∈ Finset.range N, qi δ (k + 1) * δ⁻¹ ^ k := by
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [inv_pow, div_eq_mul_inv]
  have h2 : (δ ^ 2 : K) ≠ 0 := pow_ne_zero 2 hδ
  rw [s, ← mul_inv_cancel_left₀ h2 (∑ k ∈ Finset.range N, qi δ (k + 1) * δ⁻¹ ^ k), g]
  simp only [div_eq_mul_inv, inv_pow]

/-- Bridge between homogeneous `qiHomog A B (k + 1)` and `B^k · qi (A / B) (k + 1)` over `[Field K]`. -/
theorem qiHomog_eq_pow_mul_qi (A B : K) (hB : B ≠ 0) :
    ∀ k : ℕ, qiHomog A B (k + 1) = B ^ k * qi (A / B) (k + 1)
  | 0 => by simp [qiHomog, qi]
  | 1 => by
      simp only [qiHomog, pow_one, (qi_vals (A / B)).2.2.1]
      field_simp
      ring
  | k + 2 => by
      have ih1 := qiHomog_eq_pow_mul_qi A B hB (k + 1)
      have ih0 := qiHomog_eq_pow_mul_qi A B hB k
      rw [show k + 2 + 1 = (k + 1) + 2 from rfl, qiHomog_add_two, qi_add_two, ih1, ih0]
      rw [pow_succ B (k + 1), pow_succ B k]
      field_simp

/-- Exact rational evaluation of `∑_{k < N} qi(A/B, k+1) / (A/B)^k` from `qiHomog` over `[Field K]`. -/
theorem colour_weight_partial_sum_homog (A B : K) (hA : A ≠ 0) (hB : B ≠ 0) (N : ℕ) :
    ∑ k ∈ Finset.range N, qi (A / B) (k + 1) / (A / B) ^ k =
      (A ^ 2 * (A ^ N - qiHomog A B (N + 1)) + A * B ^ 2 * qiHomog A B N) /
        (B ^ 2 * A ^ N) := by
  have hcle := qiHomog_colour_weight_cleared A B N
  have hden : B ^ 2 * A ^ N ≠ 0 := mul_ne_zero (pow_ne_zero 2 hB) (pow_ne_zero N hA)
  rw [eq_div_iff hden, ← hcle]
  have hterm : ∀ k ∈ Finset.range N,
      qi (A / B) (k + 1) / (A / B) ^ k * (B ^ 2 * A ^ N) =
        B ^ 2 * (qiHomog A B (k + 1) * A ^ (N - k)) := by
    intro k hk
    rw [Finset.mem_range] at hk
    have hkB : B ^ k ≠ 0 := pow_ne_zero k hB
    have hkA : A ^ k ≠ 0 := pow_ne_zero k hA
    rw [qiHomog_eq_pow_mul_qi A B hB k, div_pow, div_div_eq_mul_div,
      show A ^ N = A ^ k * A ^ (N - k) by rw [← pow_add]; congr 1; omega]
    field_simp
  rw [Finset.sum_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl hterm

/-- **Proton factor.** `[3]_q!/q³ = P_{S₃}(q⁻²)`, `P_{S₃}(x) = 1 + 2x + 2x² + x³`. -/
theorem bor_factor_poincare (q : K) (hq : q ≠ 0) :
    qi (q + q⁻¹) 1 * qi (q + q⁻¹) 2 * qi (q + q⁻¹) 3 / q ^ 3 =
      1 + 2 * q⁻¹ ^ 2 + 2 * (q⁻¹ ^ 2) ^ 2 + (q⁻¹ ^ 2) ^ 3 := by
  obtain ⟨-, h1, h2, h3, -⟩ := qi_vals (q + q⁻¹)
  rw [h1, h2, h3]
  field_simp
  ring

/-- **Proton factor as a state.** `[3]_q!/q³ · τ̄₀(e₊) = 1`, with
`τ̄₀(e₊) = 1/((1 + q⁻²)(1 + q⁻² + q⁻⁴))` the Frobenius value of the `S₃` symmetriser at `q⁻¹`. -/
theorem bor_factor_inv_bar_frobenius (q : K) (hq : q ≠ 0) (h2 : 1 + q⁻¹ ^ 2 ≠ 0)
    (h3 : 1 + q⁻¹ ^ 2 + q⁻¹ ^ 4 ≠ 0) :
    qi (q + q⁻¹) 1 * qi (q + q⁻¹) 2 * qi (q + q⁻¹) 3 / q ^ 3 *
      (1 / ((1 + q⁻¹ ^ 2) * (1 + q⁻¹ ^ 2 + q⁻¹ ^ 4))) = 1 := by
  rw [bor_factor_poincare q hq]
  have e : (1 : K) + 2 * q⁻¹ ^ 2 + 2 * (q⁻¹ ^ 2) ^ 2 + (q⁻¹ ^ 2) ^ 3 =
      (1 + q⁻¹ ^ 2) * (1 + q⁻¹ ^ 2 + q⁻¹ ^ 4) := by ring
  rw [e, one_div, mul_inv_cancel₀ (mul_ne_zero h2 h3)]

/-! ## The v_weak `[2]/2`: two states on `V₁` -/

/-- `[2]/2 = qdim V₁ / dim V₁`: the pivotal state over the classical state on `V₁` over `[Field K]`. -/
theorem ew_half_is_state_ratio (q : K) :
    (q + q⁻¹) / 2 = qi (q + q⁻¹) 2 / qi (2 : K) 2 := by
  rw [(qi_vals (q + q⁻¹)).2.2.1, (qi_vals (2 : K)).2.2.1]

/-- The classical normalisation `[2]/2` differs from the Markov normalisation `1` for every
`q ≠ 0, q ≠ 1` over `[Field K] [CharZero K]` (no ordering required). -/
theorem ew_half_ne_markov [CharZero K] (q : K) (hq0 : q ≠ 0) (h1 : q ≠ 1) :
    (q + q⁻¹) / 2 ≠ 1 := by
  intro h
  have h2 : (2 : K) ≠ 0 := two_ne_zero
  have hsq : (q - 1) ^ 2 = 0 := by
    have h' : q * (q + q⁻¹) = q * (1 * 2) := congrArg (q * ·) ((div_eq_iff h2).mp h)
    have hqinv : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
    linear_combination h' - hqinv
  exact h1 (sub_eq_zero.mp (pow_eq_zero hsq))

end Field

/-! ## Charge: the additive state on `B₃` is forced up to scale -/

/-- The braid relation `σ₁σ₂σ₁ = σ₂σ₁σ₂` as a relator in the free group on two letters. -/
def braidRel : FreeGroup (Fin 2) :=
  FreeGroup.of 0 * FreeGroup.of 1 * FreeGroup.of 0 *
    (FreeGroup.of 1 * FreeGroup.of 0 * FreeGroup.of 1)⁻¹

/-- `B₃ = ⟨σ₁, σ₂ | σ₁σ₂σ₁ = σ₂σ₁σ₂⟩`. -/
abbrev B3 := PresentedGroup ({braidRel} : Set (FreeGroup (Fin 2)))

/-- The writhe `B₃ → ℤ`, `σᵢ ↦ 1`. -/
def writhe : B3 →* Multiplicative ℤ :=
  PresentedGroup.toGroup (f := fun _ => Multiplicative.ofAdd (1 : ℤ)) (by
    intro r hr
    rw [Set.mem_singleton_iff] at hr
    subst hr
    simp only [braidRel, map_mul, map_inv, FreeGroup.lift_apply_of]
    apply Multiplicative.toAdd.injective
    norm_num)

/-- Every character of a group presented with the braid relator takes the same value on both
generators (they are conjugate). -/
theorem character_generators_eq {S : Set (FreeGroup (Fin 2))}
    (hS : FreeGroup.of 0 * FreeGroup.of 1 * FreeGroup.of 0 *
      (FreeGroup.of 1 * FreeGroup.of 0 * FreeGroup.of 1)⁻¹ ∈ S)
    (f : PresentedGroup S →* Multiplicative ℤ) :
    f (PresentedGroup.of 0) = f (PresentedGroup.of 1) := by
  have h := congrArg (fun x => Multiplicative.toAdd (f x)) (PresentedGroup.one_of_mem hS)
  simp only [map_mul, map_inv, map_one, toAdd_mul, toAdd_inv, toAdd_one] at h
  have e0 : PresentedGroup.mk S (FreeGroup.of 0) = PresentedGroup.of 0 := rfl
  have e1 : PresentedGroup.mk S (FreeGroup.of 1) = PresentedGroup.of 1 := rfl
  rw [e0, e1] at h
  apply Multiplicative.toAdd.injective
  linarith

/-- On `B₃`: both generators have the same character value. -/
theorem braid_character_generators_eq (f : B3 →* Multiplicative ℤ) :
    f (PresentedGroup.of 0) = f (PresentedGroup.of 1) :=
  character_generators_eq (S := ({braidRel} : Set (FreeGroup (Fin 2)))) (Set.mem_singleton _) f

/-- **Charge state forced up to scale.** Every character `f : B₃ → ℤ` is `c · writhe`, with
`c = f(σ₁)`. -/
theorem braid_character_eq_writhe (f : B3 →* Multiplicative ℤ) (g : B3) :
    Multiplicative.toAdd (f g) =
      Multiplicative.toAdd (f (PresentedGroup.of 0)) * Multiplicative.toAdd (writhe g) := by
  set c := Multiplicative.toAdd (f (PresentedGroup.of 0))
  have hf : f = (zpowGroupHom c).comp writhe := by
    apply PresentedGroup.ext
    intro x
    simp only [MonoidHom.comp_apply, writhe, PresentedGroup.toGroup.of, zpowGroupHom_apply]
    have hx : f (PresentedGroup.of x) = f (PresentedGroup.of 0) := by
      fin_cases x
      · rfl
      · exact (braid_character_generators_eq f).symm
    rw [hx, ← ofAdd_zsmul, smul_eq_mul, mul_one]
    rfl
  rw [hf]
  simp only [MonoidHom.comp_apply, zpowGroupHom_apply, toAdd_zpow, smul_eq_mul]

end QOU.MTower.MassStatesDownstream
