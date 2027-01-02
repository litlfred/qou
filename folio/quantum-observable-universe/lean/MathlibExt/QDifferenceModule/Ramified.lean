/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.QDifferenceModule.Operators
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.Data.Int.Interval
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# The module `E(c z^{t/n})`

Let `K` be the ring of the convergent Laurent series in `z`. A `q`-difference module is a finitely
generated module `M` over `K` with a bijection `Φ` that is additive and satisfies `Φ (f m) = f(q z)
Φ m`. The module `E(c z^{t/n})` is the ring of the convergent Laurent series in `x = z^{1/n}`, as a
module over `K`, with `Φ f = c x^t f(r x)`, where `r^n = q`.

* `basis`: the powers `1, x, …, x^{n-1}` are a basis;
* `linearIndependent_of_ord`: series whose orders are different modulo `n` are linearly independent;
* `isIrreducible_ramOp`, `isPure_ramOp`: if `t` and `n` are coprime, then `E(c z^{t/n})` is
  irreducible and pure of slope `t/n`.

## Why

The operator `Φ` adds `t` to the order of a series in `x`. If `t` is prime to `n`, the orders of `f,
Φ f, …, Φ^{n-1} f` are different modulo `n`, so these series are a basis for every `f ≠ 0`. Thus no
proper submodule is stable. In a relation `Φ^n f = -Σ a_i Φ^i f` the orders of the terms on the
right are different, and so the order of the left side is the least of them. This gives the Newton
polygon.

-- Ref: [vanderput2006] Theorem 3.4 and the definition of `E(c z^{t/n})` before it.
-/

set_option autoImplicit false

namespace MathlibExt.QDifferenceModule

variable {k : Type*} [CommRing k] [IsDomain k] {v : AbsoluteValue k ℝ}

/-! ## `q`-difference modules -/

section Defs

variable {M M' : Type*} [AddCommGroup M] [Module (ConvLaurent v) M] [AddCommGroup M']
    [Module (ConvLaurent v) M']

variable (v) in
/-- A `q`-difference module over the convergent Laurent series: a finitely generated module with a
bijective additive operator `Φ` such that `Φ (f m) = f(q z) Φ m`. -/
structure IsDifferenceModule (q : kˣ) (Φ : M → M) : Prop where
  finite : Module.Finite (ConvLaurent v) M
  map_add : ∀ m m', Φ (m + m') = Φ m + Φ m'
  map_smul : ∀ (f : ConvLaurent v) m, Φ (f • m) = sigma v q f • Φ m
  bijective : Function.Bijective Φ

/-- A submodule on which `Φ` is bijective. -/
def IsStable (Φ : M → M) (N : Submodule (ConvLaurent v) M) : Prop := ∀ m, Φ m ∈ N ↔ m ∈ N

variable (v) in
/-- A difference module is irreducible if it is not zero and has no proper difference submodule. -/
def IsIrreducible (Φ : M → M) : Prop :=
  Nontrivial M ∧ ∀ N : Submodule (ConvLaurent v) M, IsStable Φ N → N = ⊥ ∨ N = ⊤

/-- `e` is a cyclic vector and `Φ^m + a_{m-1} Φ^{m-1} + ⋯ + a_0` is its operator: the vectors `Φ^i
e`, `i < m`, are a basis, and the operator annihilates `e`. -/
def IsCyclicVector (Φ : M → M) (e : M) (m : ℕ) (a : ℕ → ConvLaurent v) : Prop :=
  LinearIndependent (ConvLaurent v) (fun i : Fin m => Φ^[i] e) ∧
  Submodule.span (ConvLaurent v) (Set.range fun i : Fin m => Φ^[i] e) = ⊤ ∧
  Φ^[m] e + ∑ i ∈ Finset.range m, a i • Φ^[i] e = 0

/-- The Newton polygon of `Φ^m + a_{m-1} Φ^{m-1} + ⋯ + a_0` has the one slope `s`: the points
`(i, ord a_i)` lie on or above the line through `(m, 0)` and `(0, ord a_0)`, and `ord a_0 = m s`. -/
def HasOneSlope (m : ℕ) (a : ℕ → ConvLaurent v) (s : ℚ) : Prop :=
  0 < m ∧ a 0 ≠ 0 ∧ (ord (a 0) : ℚ) = m * s ∧ ∀ i < m, a i ≠ 0 → ((m : ℚ) - i) * s ≤ ord (a i)

variable (v) in
/-- A difference module is pure of slope `s` if it has a cyclic vector and the Newton polygon of
each cyclic vector has the one slope `s`. -/
def IsPure (Φ : M → M) (s : ℚ) : Prop :=
  (∃ (e : M) (m : ℕ) (a : ℕ → ConvLaurent v), IsCyclicVector Φ e m a) ∧
  ∀ (e : M) (m : ℕ) (a : ℕ → ConvLaurent v), IsCyclicVector Φ e m a → HasOneSlope m a s

variable (v) in
/-- Two difference modules are isomorphic. -/
def IsIso (Φ : M → M) (Φ' : M' → M') : Prop := ∃ F : M ≃ₗ[ConvLaurent v] M', ∀ m, F (Φ m) = Φ' (F m)

end Defs

/-! ## The ramified module -/

variable (v) in
/-- The convergent Laurent series in `x = z^{1/n}`, as a module over the convergent Laurent series
in `z`. -/
def Ramified (_n : ℕ) : Type _ := ConvLaurent v

noncomputable instance (n : ℕ) : AddCommGroup (Ramified v n) :=
    inferInstanceAs (AddCommGroup (ConvLaurent v))

noncomputable instance (n : ℕ) [NeZero n] : Module (ConvLaurent v) (Ramified v n) :=
  Module.compHom (ConvLaurent v) (iota v n)

/-- The operator `f ↦ c x^t f(r x)` of the module `E(c z^{t/n})`. -/
noncomputable def ramOp (n : ℕ) (r c : kˣ) (t : ℤ) (f : Ramified v n) : Ramified v n :=
  mono v t (c : k) * sigma v r (show ConvLaurent v from f)

/-- A series in `x` as an element of `ConvLaurent v`. -/
def ser {n : ℕ} (f : Ramified v n) : ConvLaurent v := f

/-- A series in `x` as an element of the module. -/
def ram (n : ℕ) (f : ConvLaurent v) : Ramified v n := f

theorem ser_smul {n : ℕ} [NeZero n] (a : ConvLaurent v) (f : Ramified v n) :
    ser (a • f) = iota v n a * ser f := rfl

theorem ser_add {n : ℕ} (f g : Ramified v n) : ser (f + g) = ser f + ser g := rfl

theorem ser_zero {n : ℕ} : ser (0 : Ramified v n) = 0 := rfl

/-- `ser` as an additive map. -/
noncomputable def serHom (n : ℕ) : Ramified v n →+ ConvLaurent v := AddMonoidHom.id _

theorem ser_sum {n : ℕ} {ι : Type*} (s : Finset ι) (f : ι → Ramified v n) :
    ser (∑ i ∈ s, f i) = ∑ i ∈ s, ser (f i) := map_sum (serHom n) f s

theorem ser_ramOp {n : ℕ} (r c : kˣ) (t : ℤ) (f : Ramified v n) :
    ser (ramOp n r c t f) = mono v t (c : k) * sigma v r (ser f) := rfl

theorem ramOp_add {n : ℕ} (r c : kˣ) (t : ℤ) (f g : Ramified v n) :
    ramOp n r c t (f + g) = ramOp n r c t f + ramOp n r c t g := by
  show mono v t (c : k) * sigma v r (ser f + ser g) = _
  rw [map_add, mul_add]; rfl

theorem ramOp_smul {n : ℕ} [NeZero n] {q r : kˣ} (h : r ^ n = q) (c : kˣ) (t : ℤ)
    (a : ConvLaurent v)
    (f : Ramified v n) : ramOp n r c t (a • f) = sigma v q a • ramOp n r c t f := by
  show mono v t (c : k) * sigma v r (iota v n a * ser f) =
    iota v n (sigma v q a) * (mono v t (c : k) * sigma v r (ser f))
  rw [map_mul, iota_sigma n h]; ring

theorem mono_unit_mul_cancel (t : ℤ) (c : kˣ) (f : ConvLaurent v) :
    mono v (-t) ((c⁻¹ : kˣ) : k) * (mono v t (c : k) * f) = f := by
  rw [← mul_assoc, mono_mul_mono, neg_add_cancel, Units.inv_mul, mono_zero_one, one_mul]

theorem ramOp_bijective {n : ℕ} (r c : kˣ) (t : ℤ) :
    Function.Bijective (ramOp (v := v) n r c t) := by
  refine ⟨fun f g h => (sigma_bijective (v := v) r).1 ?_, fun g => ?_⟩
  · have := congrArg (mono v (-t) ((c⁻¹ : kˣ) : k) * ser ·) h
    simp only [ser_ramOp, mono_unit_mul_cancel] at this
    exact this
  · obtain ⟨f, hf⟩ := (sigma_bijective (v := v) r).2 (mono v (-t) ((c⁻¹ : kˣ) : k) * ser g)
    refine ⟨ram n f, ?_⟩
    show mono v t (c : k) * sigma v r f = g
    rw [hf]
    have := mono_unit_mul_cancel (v := v) (-t) c⁻¹ (ser g)
    rwa [neg_neg, inv_inv] at this

theorem ramOp_ne_zero {n : ℕ} (r c : kˣ) (t : ℤ) {f : Ramified v n} (hf : ser f ≠ 0) :
    ser (ramOp n r c t f) ≠ 0 := mul_ne_zero (mono_ne_zero t c.ne_zero) (sigma_ne_zero r hf)

theorem iterate_ne_zero {n : ℕ} (r c : kˣ) (t : ℤ) {f : Ramified v n} (hf : ser f ≠ 0) (i : ℕ) :
    ser ((ramOp n r c t)^[i] f) ≠ 0 := by
  induction i with
  | zero => exact hf
  | succ i ih => rw [Function.iterate_succ_apply']; exact ramOp_ne_zero r c t ih

/-- The operator adds `t` to the order. -/
theorem ord_iterate {n : ℕ} (r c : kˣ) (t : ℤ) {f : Ramified v n} (hf : ser f ≠ 0) (i : ℕ) :
    ord (ser ((ramOp n r c t)^[i] f)) = ord (ser f) + i * t := by
  induction i with
  | zero => simp
  | succ i ih =>
    rw [Function.iterate_succ_apply', ser_ramOp, ord_mul (mono_ne_zero t c.ne_zero)
      (sigma_ne_zero r (iterate_ne_zero r c t hf i)), ord_mono t c.ne_zero, ord_sigma, ih]
    push_cast; ring

/-! ## Sums of series with different orders -/

/-- In a sum of series with different orders, the coefficient at the least order is that of one
term. -/
theorem cf_sum_of_ord {ι : Type*} (s : Finset ι) (g : ι → ConvLaurent v)
    (hinj : ∀ i ∈ s, ∀ j ∈ s, g i ≠ 0 → g j ≠ 0 → ord (g i) = ord (g j) → i = j) {i₀ : ι}
        (hi₀ : i₀ ∈ s)
    (h0 : g i₀ ≠ 0) (hmin : ∀ i ∈ s, g i ≠ 0 → ord (g i₀) ≤ ord (g i)) :
    cf (∑ i ∈ s, g i) (ord (g i₀)) = cf (g i₀) (ord (g i₀)) := by
  rw [cf_sum]
  refine Finset.sum_eq_single_of_mem i₀ hi₀ fun i hi hne => ?_
  by_cases h : g i = 0
  · rw [h]; rfl
  · exact cf_of_lt_ord (lt_of_le_of_ne (hmin i hi h) fun he => hne (hinj i₀ hi₀ i hi h0 h he).symm)

omit [CommRing k] [IsDomain k] in
theorem exists_least {ι : Type*} (s : Finset ι) (P : ι → Prop) (w : ι → ℤ) (h : ∃ i ∈ s, P i) :
    ∃ i₀ ∈ s, P i₀ ∧ ∀ i ∈ s, P i → w i₀ ≤ w i := by
  obtain ⟨i, hi, hP⟩ := h
  obtain ⟨i₀, h1, h2⟩ := Set.exists_min_image {i | i ∈ s ∧ P i} w
    (s.finite_toSet.subset fun _ h => h.1) ⟨i, hi, hP⟩
  exact ⟨i₀, h1.1, h1.2, fun i hi hP => h2 i ⟨hi, hP⟩⟩

/-- Series in `x` whose orders are different modulo `n` are linearly independent. -/
theorem linearIndependent_of_ord {n m : ℕ} [NeZero n] (f : Fin m → Ramified v n)
    (hf : ∀ i, ser (f i) ≠ 0)
    (h : ∀ i j, (n : ℤ) ∣ ord (ser (f i)) - ord (ser (f j)) → i = j) :
    LinearIndependent (ConvLaurent v) f := by
  rw [Fintype.linearIndependent_iff]
  intro a ha
  by_contra hne
  push_neg at hne
  obtain ⟨i, hi⟩ := hne
  have hne : ∀ i, a i ≠ 0 → ser (a i • f i) ≠ 0 :=
      fun i hi => mul_ne_zero (iota_ne_zero n hi) (hf i)
  have ho : ∀ i, a i ≠ 0 → ord (ser (a i • f i)) = n * ord (a i) + ord (ser (f i)) := fun i hi => by
    rw [ser_smul, ord_mul (iota_ne_zero n hi) (hf i), ord_iota]
  have ha' : ∀ i, ser (a i • f i) ≠ 0 → a i ≠ 0 := fun i h h0 => h (by rw [h0, zero_smul]; rfl)
  obtain ⟨i₀, -, h1, h2⟩ := exists_least Finset.univ (fun i => ser (a i • f i) ≠ 0)
    (fun i => ord (ser (a i • f i))) ⟨i, Finset.mem_univ i, hne i hi⟩
  have := cf_sum_of_ord Finset.univ (fun i => ser (a i • f i)) (fun i _ j _ hi hj he => ?_)
    (Finset.mem_univ i₀) h1 h2
  · rw [← ser_sum, ha] at this
    exact cf_ord_ne h1 this.symm
  · rw [ho i (ha' i hi), ho j (ha' j hj)] at he
    exact h i j ⟨ord (a j) - ord (a i), by linear_combination he⟩

/-! ## The basis `1, x, …, x^{n-1}` -/

/-- The part of a series with the exponents `n i + j`, as a series in `z`. -/
theorem exists_part (n : ℕ) [NeZero n] (f : ConvLaurent v) (j : ℕ) :
    ∃ g : ConvLaurent v, ∀ i, cf g i = cf f (n * i + j) := by
  have hn : 0 < n := Nat.pos_of_neZero n
  have hn' : (0 : ℤ) < n := by exact_mod_cast hn
  obtain ⟨m, h0, C, R, hC, hR, h⟩ := mem_iff.1 f.2
  have hz : ∀ i : ℤ, i < -((m + j : ℕ) : ℤ) → cf f (n * i + j) = 0 := fun i hi => h0 _ (by
    push_cast at hi; nlinarith)
  let g : HahnSeries ℤ k := ⟨fun i => cf f (n * i + j),
      (BddBelow.isWF (s := Function.support fun i : ℤ => cf f (n * i + j))
    ⟨-((m + j : ℕ) : ℤ), fun i hi => not_lt.1 fun hlt => hi (hz i hlt)⟩).isPWO⟩
  refine ⟨⟨g, mem_iff.2 ⟨m + j, hz, C * R ^ (m + j), R ^ n, by positivity, one_le_pow₀ hR,
      fun l => ?_⟩⟩,
    fun i => rfl⟩
  rw [PowerSeries.coeff_mk]
  show v (cf f (n * ((l : ℤ) - (m + j : ℕ)) + j)) ≤ _
  by_cases hl : n * ((l : ℤ) - (m + j : ℕ)) + j < -m
  · rw [show cf f _ = 0 from h0 _ hl, map_zero]; positivity
  · obtain ⟨s, hs⟩ := Int.eq_ofNat_of_zero_le
        (show 0 ≤ n * ((l : ℤ) - (m + j : ℕ)) + j + m by omega)
    have h1 := h s
    rw [PowerSeries.coeff_mk, ← hs, add_sub_cancel_right] at h1
    refine h1.trans ?_
    rw [← pow_mul, mul_assoc, ← pow_add]
    refine mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hR ?_) hC
    have : (s : ℤ) ≤ m + j + n * l := by
      rw [← hs]; push_cast; nlinarith
    exact_mod_cast this

/-- The powers `1, x, …, x^{n-1}`. -/
noncomputable def powers (n : ℕ) (j : Fin n) : Ramified v n := ram n (mono v (j : ℕ) 1)

theorem linearIndependent_powers (n : ℕ) [NeZero n] :
    LinearIndependent (ConvLaurent v) (powers (v := v) n) := by
  refine linearIndependent_of_ord _ (fun j => mono_ne_zero _ one_ne_zero) fun i j h => ?_
  rw [show ord (ser (powers (v := v) n i)) = (i : ℕ) from ord_mono _ one_ne_zero,
    show ord (ser (powers (v := v) n j)) = (j : ℕ) from ord_mono _ one_ne_zero] at h
  obtain ⟨l, hl⟩ := h
  have hi := i.2
  have hj := j.2
  have : l = 0 := by
    have h1 : (n : ℤ) * l < n * 1 := by omega
    have h2 : (n : ℤ) * (-1) < n * l := by omega
    have h3 := lt_of_mul_lt_mul_left h1 (Int.natCast_nonneg n)
    have h4 := lt_of_mul_lt_mul_left h2 (Int.natCast_nonneg n)
    omega
  rw [this, mul_zero] at hl
  exact Fin.ext (by omega)

theorem span_powers (n : ℕ) [NeZero n] :
    ⊤ ≤ Submodule.span (ConvLaurent v) (Set.range (powers (v := v) n)) := by
  intro f _
  have hn' : (0 : ℤ) < n := by exact_mod_cast Nat.pos_of_neZero n
  choose g hg using fun j : Fin n => exists_part n (ser f) j
  have hf : f = ∑ j, g j • powers (v := v) n j := by
    refine ext_cf fun i => ?_
    have hsum : cf (ser (∑ j, g j • powers (v := v) n j)) i = ∑ j,
        cf (iota v n (g j) * mono v (j : ℕ) 1) i := by
      rw [ser_sum, cf_sum]
      rfl
    refine Eq.trans ?_ hsum.symm
    have h1 : ((i % n).toNat : ℤ) = i % n := Int.toNat_of_nonneg (Int.emod_nonneg i hn'.ne')
    have hlt := Int.emod_lt_of_pos i hn'
    let j₀ : Fin n := ⟨(i % n).toNat, by omega⟩
    rw [Finset.sum_eq_single j₀]
    · rw [mul_comm, cf_mono_mul, one_mul, show i - ((j₀ : ℕ) : ℤ) = n * (i / n) by
        have := Int.mul_ediv_add_emod i n
        show i - ((i % n).toNat : ℤ) = _
        omega, cf_iota, hg]
      congr 1
      have := Int.mul_ediv_add_emod i n
      show i = n * (i / n) + ((i % n).toNat : ℤ)
      omega
    · intro j _ hj
      rw [mul_comm, cf_mono_mul, one_mul]
      refine cf_iota_of_not_dvd n _ fun hd => hj (Fin.ext ?_)
      have h2 : i % n = ((j : ℕ) : ℤ) % n := by
        obtain ⟨l, hl⟩ := hd
        rw [show i = (j : ℕ) + n * l by linear_combination hl, Int.add_mul_emod_self_left]
      rw [Int.emod_eq_of_lt (Int.natCast_nonneg _) (by exact_mod_cast j.2)] at h2
      show (j : ℕ) = (i % n).toNat
      omega
    · simp
  rw [hf]
  exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)

/-- The powers `1, x, …, x^{n-1}` are a basis of the series in `x` over the series in `z`. -/
noncomputable def basis (n : ℕ) [NeZero n] : Module.Basis (Fin n) (ConvLaurent v) (Ramified v n) :=
  Module.Basis.mk (linearIndependent_powers n) (span_powers n)

theorem isDifferenceModule_ramOp {n : ℕ} [NeZero n] {q r : kˣ} (h : r ^ n = q) (c : kˣ) (t : ℤ) :
    IsDifferenceModule v q (ramOp (v := v) n r c t) :=
  ⟨Module.Finite.of_basis (basis (v := v) n), ramOp_add r c t, ramOp_smul h c t,
      ramOp_bijective r c t⟩

/-! ## Irreducible and pure -/

section Coprime

variable {n : ℕ} [NeZero n] (r c : kˣ) {t : ℤ} (ht : IsCoprime t (n : ℤ))

include ht

theorem linearIndependent_iterate {f : Ramified v n} (hf : ser f ≠ 0) :
    LinearIndependent (ConvLaurent v) fun i : Fin n => (ramOp n r c t)^[i] f := by
  refine linearIndependent_of_ord _ (fun i => iterate_ne_zero r c t hf i) fun i j h => ?_
  rw [ord_iterate r c t hf, ord_iterate r c t hf,
    show ord (ser f) + ((i : ℕ) : ℤ) * t - (ord (ser f) + ((j : ℕ) : ℤ) * t) =
      t * (((i : ℕ) : ℤ) - ((j : ℕ) : ℤ)) by ring] at h
  obtain ⟨l, hl⟩ := ht.symm.dvd_of_dvd_mul_left h
  have hi := i.2
  have hj := j.2
  have : l = 0 := by
    have h1 : (n : ℤ) * l < n * 1 := by omega
    have h2 : (n : ℤ) * (-1) < n * l := by omega
    have h3 := lt_of_mul_lt_mul_left h1 (Int.natCast_nonneg n)
    have h4 := lt_of_mul_lt_mul_left h2 (Int.natCast_nonneg n)
    omega
  rw [this, mul_zero] at hl
  exact Fin.ext (by omega)

/-- Every nonzero vector is cyclic. -/
theorem span_iterate (hk : IsField k) {f : Ramified v n} (hf : ser f ≠ 0) :
    Submodule.span (ConvLaurent v) (Set.range fun i : Fin n => (ramOp n r c t)^[i] f) = ⊤ := by
  letI := (isField (v := v) hk).toField
  haveI : Module.Finite (ConvLaurent v) (Ramified v n) := Module.Finite.of_basis (basis n)
  have hfr : Module.finrank (ConvLaurent v) (Ramified v n) = n := by
    rw [Module.finrank_eq_card_basis (basis n), Fintype.card_fin]
  exact (linearIndependent_iterate r c ht hf).span_eq_top_of_card_eq_finrank'
    (by rw [Fintype.card_fin, hfr])

/-- **`E(c z^{t/n})` is irreducible**, for `t` prime to `n`. -/
theorem isIrreducible_ramOp (hk : IsField k) : IsIrreducible v (ramOp (v := v) n r c t) := by
  refine ⟨⟨ram n 1, 0, fun h => one_ne_zero (α := ConvLaurent v) h⟩, fun N hN => ?_⟩
  by_cases h : ∀ f ∈ N, f = 0
  · exact Or.inl ((Submodule.eq_bot_iff N).2 h)
  · push_neg at h
    obtain ⟨f, hfN, hf⟩ := h
    have hit : ∀ i, (ramOp n r c t)^[i] f ∈ N := fun i => by
      induction i with
      | zero => exact hfN
      | succ i ih => rw [Function.iterate_succ_apply']; exact (hN _).2 ih
    refine Or.inr (top_le_iff.1 ?_)
    rw [← span_iterate r c ht hk (show ser f ≠ 0 from hf), Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    exact hit i

/-- **`E(c z^{t/n})` is pure of slope `t/n`**, for `t` prime to `n`. -/
theorem isPure_ramOp (hk : IsField k) : IsPure v (ramOp (v := v) n r c t) (t / n) := by
  have hn : 0 < n := Nat.pos_of_neZero n
  have hnZ : (0 : ℤ) < n := by exact_mod_cast hn
  have hnQ : (0 : ℚ) < n := by exact_mod_cast hn
  constructor
  · have h1 : ser (ram n (1 : ConvLaurent v)) ≠ 0 := one_ne_zero
    have hmem : (ramOp n r c t)^[n] (ram n (1 : ConvLaurent v)) ∈ Submodule.span (ConvLaurent v)
        (Set.range fun i : Fin n => (ramOp n r c t)^[i] (ram n (1 : ConvLaurent v))) := by
      rw [span_iterate r c ht hk h1]; trivial
    obtain ⟨a, ha⟩ := (Submodule.mem_span_range_iff_exists_fun _).1 hmem
    refine ⟨ram n 1, n, fun i => if h : i < n then -a ⟨i, h⟩ else 0,
        linearIndependent_iterate r c ht h1,
      span_iterate r c ht hk h1, ?_⟩
    rw [Finset.sum_range, ← ha, ← Finset.sum_add_distrib]
    refine Finset.sum_eq_zero fun i _ => ?_
    beta_reduce
    rw [dif_pos i.2, neg_smul, add_neg_cancel]
  · rintro e m a ⟨hli, hsp, hrel⟩
    obtain rfl : m = n := by
      have h1 := Module.finrank_eq_card_basis (Module.Basis.mk hli hsp.ge)
      have h2 := Module.finrank_eq_card_basis (basis (v := v) n)
      rw [Fintype.card_fin] at h1 h2
      omega
    have he : ser e ≠ 0 := hli.ne_zero (⟨0, hn⟩ : Fin m)
    set Φ := ramOp (v := v) m r c t
    let g : ℕ → ConvLaurent v := fun i => ser (a i • Φ^[i] e)
    have hg : ∀ i, a i ≠ 0 → g i ≠ 0 := fun i hi =>
      mul_ne_zero (iota_ne_zero m hi) (iterate_ne_zero r c t he i)
    have hg' : ∀ i, g i ≠ 0 → a i ≠ 0 := fun i h h0 => h (by
      show ser (a i • Φ^[i] e) = 0
      rw [h0, zero_smul]; rfl)
    have ho : ∀ i, a i ≠ 0 → ord (g i) = m * ord (a i) + (ord (ser e) + i * t) := fun i hi => by
      show ord (iota v m (a i) * ser (Φ^[i] e)) = _
      rw [ord_mul (iota_ne_zero m hi) (iterate_ne_zero r c t he i), ord_iota, ord_iterate r c t he]
    have hsum : ser (Φ^[m] e) = -∑ i ∈ Finset.range m, g i := by
      rw [← ser_sum]
      exact eq_neg_of_add_eq_zero_left (by rw [← ser_add, hrel]; rfl)
    have hm0 := iterate_ne_zero r c t he m
    have hex : ∃ i ∈ Finset.range m, g i ≠ 0 := by
      by_contra hcon
      push_neg at hcon
      rw [Finset.sum_eq_zero hcon, neg_zero] at hsum
      exact hm0 hsum
    obtain ⟨i₀, h1, h1', hmin⟩ :=
        exists_least (Finset.range m) (fun i => g i ≠ 0) (fun i => ord (g i)) hex
    have hinj : ∀ i ∈ Finset.range m, ∀ j ∈ Finset.range m, g i ≠ 0 → g j ≠ 0 →
        ord (g i) = ord (g j) → i = j := fun i hi j hj h h' he => by
      rw [ho i (hg' i h), ho j (hg' j h')] at he
      have hd : (m : ℤ) ∣ t * ((i : ℤ) - j) := ⟨ord (a j) - ord (a i), by linear_combination he⟩
      obtain ⟨l, hl⟩ := ht.symm.dvd_of_dvd_mul_left hd
      have hi := Finset.mem_range.1 hi
      have hj := Finset.mem_range.1 hj
      have : l = 0 := by
        have h1 : (m : ℤ) * l < m * 1 := by omega
        have h2 : (m : ℤ) * (-1) < m * l := by omega
        have h3 := lt_of_mul_lt_mul_left h1 hnZ.le
        have h4 := lt_of_mul_lt_mul_left h2 hnZ.le
        omega
      rw [this, mul_zero] at hl
      omega
    have hcf := cf_sum_of_ord _ g hinj h1 h1' hmin
    have hlow : ∀ l < ord (g i₀), cf (∑ i ∈ Finset.range m, g i) l = 0 := fun l hl => by
      rw [cf_sum]
      refine Finset.sum_eq_zero fun i hi => ?_
      by_cases h : g i = 0
      · rw [h]; rfl
      · exact cf_of_lt_ord (hl.trans_le (hmin i hi h))
    have hordS : ord (∑ i ∈ Finset.range m, g i) = ord (g i₀) :=
      ord_eq (by rw [hcf]; exact cf_ord_ne h1') hlow
    have hord : ord (g i₀) = ord (ser e) + m * t := by
      rw [← ord_iterate r c t he m, hsum, ← hordS]
      by_cases hS : ∑ i ∈ Finset.range m, g i = 0
      · exact absurd (by rw [hsum, hS, neg_zero]) hm0
      · exact (HahnSeries.order_neg (f := (∑ i ∈ Finset.range m, g i).1)).symm
    have hi₀ := Finset.mem_range.1 h1
    have h3 := ho i₀ (hg' i₀ h1')
    have hz : i₀ = 0 := by
      have hd : (m : ℤ) ∣ t * (i₀ : ℤ) := ⟨t - ord (a i₀), by linear_combination hord - h3⟩
      have hd' : m ∣ i₀ := by exact_mod_cast ht.symm.dvd_of_dvd_mul_left hd
      exact Nat.eq_zero_of_dvd_of_lt hd' hi₀
    subst hz
    have h4 : ord (a 0) = t := by
      have h5 : (m : ℤ) * ord (a 0) = m * t := by
        push_cast at h3; linear_combination hord - h3
      exact mul_left_cancel₀ hnZ.ne' h5
    refine ⟨hn, hg' 0 h1', ?_, fun i hi h => ?_⟩
    · rw [h4]; exact (mul_div_cancel₀ (t : ℚ) hnQ.ne').symm
    · have h5 := hmin i (Finset.mem_range.2 hi) (hg i h)
      rw [hord, ho i h] at h5
      have h6 : ((m : ℤ) - i) * t ≤ m * ord (a i) := by linarith
      have h7 : ((m : ℚ) - i) * t ≤ m * ord (a i) := by exact_mod_cast h6
      rw [← mul_div_assoc, div_le_iff₀ hnQ]
      linarith

end Coprime

end MathlibExt.QDifferenceModule
