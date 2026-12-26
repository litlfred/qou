import QOU.MathlibExt.BringGenus.FourierPoint

/-! # Weierstrass points in terms of the canonical functions

`IsWeierstrass k F p`: some nonconstant function has its only pole at `p`, of order at most the
genus. `weierstrass_iff_canonical`: on Bring's curve, by Riemann–Roch, this holds exactly when some
combination of the canonical functions `1, t, x t², x t³` vanishes at `p` to order 4 more than the
least order that these functions have there. -/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain nonZeroDivisors BringWeierstrassPoints BringCyclicFixedPoints

namespace RiemannRoch

section near

variable {F : Type*} [Field F] {ν : F → ℤ} (h : IsNormVal ν)

include h in
theorem Near.sum {ι : Type*} {n : ℤ} (s : Finset ι) (f : ι → F) (hf : ∀ i ∈ s, Near ν n (f i)) :
    Near ν n (∑ i ∈ s, f i) := by
  induction s using Finset.cons_induction with
  | empty => exact .inl Finset.sum_empty
  | cons a s ha ih =>
    rw [Finset.sum_cons]
    exact Near.add h (hf a (Finset.mem_cons_self a s))
      (ih fun i hi => hf i (Finset.mem_cons_of_mem hi))

variable {k : Type*} [Field k] [Algebra k F] (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k F c) = 0)

include h hk in
/-- A combination of functions with different orders, all at most `M`, has order at most `M`. -/
theorem not_near_of_distinct {ι : Type*} [Fintype ι] [DecidableEq ι] {e : ι → F} (he : ∀ i, e i ≠ 0)
    (hinj : Function.Injective fun i => ν (e i)) {M : ℤ} (hM : ∀ i, ν (e i) ≤ M) {m : ι → k}
    (hy : ∑ i, algebraMap k F (m i) * e i ≠ 0) :
    ¬ Near ν (M + 1) (∑ i, algebraMap k F (m i) * e i) := by
  intro hn
  have hne : ∃ i, m i ≠ 0 := by
    by_contra h0
    push_neg at h0
    exact hy (Finset.sum_eq_zero fun i _ => by rw [h0, map_zero, zero_mul])
  obtain ⟨j, hj, hmin⟩ := Set.exists_min_image {i | m i ≠ 0} (fun i => ν (e i))
    (Set.toFinite _) hne
  have hj' : algebraMap k F (m j) ≠ 0 := (_root_.map_ne_zero _).2 hj
  have hrest : Near ν (ν (e j) + 1) (∑ i ∈ Finset.univ.filter (· ≠ j), algebraMap k F (m i)
      * e i) := by
    refine Near.sum h _ _ fun i hi => ?_
    by_cases h0 : m i = 0
    · exact .inl (by rw [h0, map_zero, zero_mul])
    · refine .inr ?_
      rw [h.mul _ _ ((_root_.map_ne_zero _).2 h0) (he i), hk _ h0, zero_add]
      have h1 : ν (e j) ≤ ν (e i) := hmin i h0
      have h2 : ν (e i) ≠ ν (e j) := fun e => (Finset.mem_filter.1 hi).2 (hinj e)
      omega
  have hsplit : algebraMap k F (m j) * e j = ∑ i, algebraMap k F (m i) * e i -
      ∑ i ∈ Finset.univ.filter (· ≠ j), algebraMap k F (m i) * e i := by
    rw [← Finset.sum_filter_add_sum_filter_not Finset.univ (· ≠ j)]
    rw [add_sub_cancel_left]
    simp only [not_not]
    rw [Finset.filter_eq', if_pos (Finset.mem_univ j), Finset.sum_singleton]
  have := Near.sub h (Near.mono hn (by have := hM j; omega : ν (e j) + 1 ≤ M + 1)) hrest
  rw [← hsplit] at this
  have h3 := this.resolve_left (mul_ne_zero hj' (he j))
  rw [h.mul _ _ hj' (he j), hk _ hj] at h3
  omega

end near

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

theorem dcoeff_sub (D E : Divisor (chart₁ k F) (chart₂ k F)) (p) :
    dcoeff (D - E) p = dcoeff D p - dcoeff E p := by
  rcases p with v | v <;> rfl

/-- `p` is a **Weierstrass point**: some function has its only pole at `p`, of order at most the
genus. -/
def IsWeierstrass (k F : Type*) [Field k] [Field F] [Algebra k F] [Algebra k[X] F]
    [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
    [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
    [Algebra.IsSeparable (RatFunc k) F] (p : Place (chart₁ k F) (chart₂ k F)) : Prop :=
  2 ≤ Module.finrank k (L k F (pointDiv k F p (genus k F)))

/-- **Riemann–Roch at a Weierstrass point of Bring's curve**: a canonical function vanishes to order
4 there. -/
theorem weierstrass_iff_canonical {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t) {ζ : k}
    (hζ : IsPrimitiveRoot ζ 5) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0) (hg : genus k F = 4)
    {p : Place (chart₁ k F) (chart₂ k F)} (hp : placeDeg k (chart₁ k F) (chart₂ k F) p = 1) {μ : ℤ}
    (hμ : ∀ i, μ ≤ pord p (eig (algebraMap k[X] F X) t i))
    (hμ' : ∃ i, pord p (eig (algebraMap k[X] F X) t i) = μ) :
    IsWeierstrass k F p ↔ ∃ m : Fin 4 → k,
      ∑ i, algebraMap k F (m i) * eig (algebraMap k[X] F X) t i ≠ 0 ∧
        Near (pord p) (μ + 4) (∑ i, algebraMap k F (m i) * eig (algebraMap k[X] F X) t i) := by
  obtain ⟨W, hRR, -, -, hL, hbase⟩ := model_canonical hm hζ h2 h5
  obtain ⟨hx, hx₁, hx₂, ht⟩ := hm.ne_zero h2
  have hne : ∀ i, eig (algebraMap k[X] F X) t i ≠ 0 := by
    intro i
    fin_cases i
    · exact one_ne_zero
    · exact ht
    · exact mul_ne_zero hx (pow_ne_zero 2 ht)
    · exact mul_ne_zero hx (pow_ne_zero 3 ht)
  have hWp : μ = -dcoeff W p := by
    obtain ⟨i, hi⟩ := hbase p
    obtain ⟨j, hj⟩ := hμ'
    have h1 := hμ i
    have h2 : eig (algebraMap k[X] F X) t j ∈ L k F W := by
      rw [hL]; exact Submodule.subset_span ⟨j, rfl⟩
    have h3 := (mem_L_iff_pord (hne j)).1 h2 p
    omega
  have hD := hRR (pointDiv k F p (genus k F))
  rw [deg_pointDiv, hp, hg] at hD
  have hmem : ∀ y : F, y ≠ 0 → (y ∈ L k F (W - pointDiv k F p 4) ↔
      y ∈ L k F W ∧ Near (pord p) (μ + 4) y) := fun y hy => by
    rw [mem_L_iff_pord hy, mem_L_iff_pord hy]
    have hc : ∀ q, dcoeff (W - pointDiv k F p 4) q =
        dcoeff W q - (Finsupp.single p (4 : ℤ)) q := fun q => by
      rw [dcoeff_sub, pointDiv, dcoeff_divEquiv]
    constructor
    · intro h
      refine ⟨fun q => ?_, .inr ?_⟩
      · have h1 := h q
        rw [hc] at h1
        have : 0 ≤ (Finsupp.single p (4 : ℤ)) q := by
          by_cases hq : q = p
          · rw [hq, Finsupp.single_eq_same]; norm_num
          · rw [Finsupp.single_eq_of_ne hq]
        omega
      · have h1 := h p
        rw [hc, Finsupp.single_eq_same] at h1
        omega
    · rintro ⟨h1, h3⟩ q
      rw [hc]
      by_cases hq : q = p
      · subst hq
        rw [Finsupp.single_eq_same]
        have := h3.resolve_left hy
        omega
      · rw [Finsupp.single_eq_of_ne hq]
        have := h1 q
        omega
  have hspan : ∀ y : F, y ∈ L k F W ↔ ∃ m : Fin 4 → k,
      ∑ i, algebraMap k F (m i) * eig (algebraMap k[X] F X) t i = y := fun y => by
    rw [hL, Submodule.mem_span_range_iff_exists_fun]
    simp only [Algebra.smul_def]
  have hfin : FiniteDimensional k (L k F (W - pointDiv k F p 4)) := (riemann k F _).1
  rw [IsWeierstrass, hg]
  push_cast at hD ⊢
  have hbot : (2 ≤ Module.finrank k (L k F (pointDiv k F p 4))) ↔
      L k F (W - pointDiv k F p 4) ≠ ⊥ := by
    rw [ne_eq, ← Submodule.finrank_eq_zero (R := k)]
    omega
  rw [hbot, Submodule.ne_bot_iff]
  constructor
  · rintro ⟨y, hy, hy0⟩
    obtain ⟨h1, h3⟩ := (hmem y hy0).1 hy
    obtain ⟨m, rfl⟩ := (hspan y).1 h1
    exact ⟨m, hy0, h3⟩
  · rintro ⟨m, hy0, h3⟩
    exact ⟨_, (hmem _ hy0).2 ⟨(hspan _).2 ⟨m, rfl⟩, h3⟩, hy0⟩

end RiemannRoch
