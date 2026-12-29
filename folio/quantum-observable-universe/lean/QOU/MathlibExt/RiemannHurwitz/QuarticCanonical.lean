import QOU.MathlibExt.RiemannHurwitz.QuarticCurves
import QOU.MathlibExt.RiemannHurwitz.Lewittes
import QOU.MathlibExt.BringGenus.PoleDegree

/-!
# The canonical divisor of a quartic `𝒞_t`

`IsQuartic k t x y`: `E = k(x, y)` with `x⁴ + y⁴ + 1 + t (x² y² + y² + x²) = 0` and
`t ∉ {-1, 2, -2}`. Let the genus be 3, and let `D` be the divisor of poles of `x`.

* `finrank_le_deg`: `ℓ(D') ≤ deg D'` when `deg D' ≥ 1` and the genus is not zero.
* `canonical`: `deg D = [E : k(x)] = 4`, `D` is a canonical divisor, and `L(D)` has the basis
  `1, x, y`.

## Why

The equation is monic in `y`, so `y` has no pole that `x` does not have, of the same order at most:
`1, x, y ∈ L(D)`. Let `d = deg D ≤ 4` and let `W` be canonical. Riemann–Roch gives
`ℓ(W - D) = ℓ(D) + 2 - d ≥ 5 - d`, while `deg (W - D) = 4 - d`. If `d < 4`, this contradicts
`finrank_le_deg`. So `d = 4`, and `W - D` is equivalent to an effective divisor of degree 0.

-- Ref: [reyes-carocca-2022] Reyes-Carocca, §4, Theorem 2 (the family `𝒞_t`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain

namespace RiemannRoch.KleinFourQuartic

/-- `E = k(x, y)` is the function field of the quartic `𝒞_t`. -/
structure IsQuartic (k : Type*) {E : Type*} [Field k] [Field E] [Algebra k E] (t : k) (x y : E) :
    Prop where
  trans : Transcendental k x
  gen : IntermediateField.adjoin k {x, y} = ⊤
  rel : x ^ 4 + y ^ 4 + 1 + algebraMap k E t * (x ^ 2 * y ^ 2 + y ^ 2 + x ^ 2) = 0
  ne₁ : t ≠ -1
  ne₂ : t ≠ 2
  ne₃ : t ≠ -2

section valuation

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E] {ν : E → ℤ}
  (h : IsNormVal ν) (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k E c) = 0)
include h hk

/-- A pole of `y` is a pole of `x`, of the same order at least. -/
theorem pole_le {t : k} {x y : E} (hx : x ≠ 0) (hy : y ≠ 0)
    (hrel : x ^ 4 + y ^ 4 + 1 + algebraMap k E t * (x ^ 2 * y ^ 2 + y ^ 2 + x ^ 2) = 0)
    (hν : ν y < 0) : ν x ≤ ν y := by
  by_contra hlt
  push_neg at hlt
  have hz : Near ν 1 y⁻¹ := .inr (by rw [h.inv hy]; omega)
  have hw : Near ν 1 (x * y⁻¹) := .inr (by
    rw [h.mul _ _ hx (inv_ne_zero hy), h.inv hy]; omega)
  have h0 : ∀ {f : E}, Near ν 1 f → Near ν 0 f := fun hf => hf.mono (by norm_num)
  have hsq : ∀ {f : E}, Near ν 1 f → Near ν 1 (f ^ 2) := fun hf => by
    rw [pow_two]; exact Near.mul_left h (h0 hf) hf
  have hq : ∀ {f : E}, Near ν 1 f → Near ν 1 (f ^ 4) := fun {f} hf => by
    rw [show f ^ 4 = (f ^ 2) ^ 2 by ring]; exact hsq (hsq hf)
  have h1 : Near ν 1 (algebraMap k E 1) := by
    have e : algebraMap k E 1 = -((x * y⁻¹) ^ 4 + (y⁻¹) ^ 4 + algebraMap k E t *
        ((x * y⁻¹) ^ 2 + (y⁻¹) ^ 2 + (x * y⁻¹) ^ 2 * (y⁻¹) ^ 2)) := by
      rw [map_one]
      linear_combination (y)⁻¹ ^ 4 * hrel - (((y * (y)⁻¹) + 1) * ((y * (y)⁻¹) ^ 2 + 1) + algebraMap k E t * ((x) ^ 2 + (1) ^ 2) * (y)⁻¹ ^ 2 * ((y * (y)⁻¹) + 1)) * mul_inv_cancel₀ hy
    rw [e]
    refine Near.neg h (Near.add h (Near.add h (hq hw) (hq hz)) (Near.mul_left h
      (Near.const h hk t) (Near.add h (Near.add h (hsq hw) (hsq hz)) ?_)))
    exact Near.mul_left h (h0 (hsq hw)) (hsq hz)
  exact one_ne_zero (Near.const_eq_zero h hk h1)

end valuation

section degree

/-- The equation of `y` over `K ∋ x`. -/
noncomputable def quarticPoly {k K : Type*} [Field k] [Field K] [Algebra k K] (t : k) (u : K) :
    K[X] :=
  X ^ 4 + C (algebraMap k K t * (u ^ 2 + 1)) * X ^ 2 + C (u ^ 4 + 1 + algebraMap k K t * u ^ 2)

theorem quarticPoly_monic {k K : Type*} [Field k] [Field K] [Algebra k K] (t : k) (u : K) :
    (quarticPoly t u).Monic := by
  rw [quarticPoly]; monicity!

theorem quarticPoly_natDegree {k K : Type*} [Field k] [Field K] [Algebra k K] (t : k) (u : K) :
    (quarticPoly t u).natDegree = 4 := by
  rw [quarticPoly]; compute_degree!

theorem aeval_quarticPoly {k K E : Type*} [Field k] [Field K] [Field E] [Algebra k K]
    [Algebra k E] [Algebra K E] [IsScalarTower k K E] {t : k} {x y : E} {u : K}
    (hrel : x ^ 4 + y ^ 4 + 1 + algebraMap k E t * (x ^ 2 * y ^ 2 + y ^ 2 + x ^ 2) = 0)
    (hu : algebraMap K E u = x) : aeval y (quarticPoly t u) = 0 := by
  rw [quarticPoly]
  simp only [map_add, map_mul, map_pow, aeval_X, aeval_C, map_one, hu,
    ← IsScalarTower.algebraMap_apply k K E]
  linear_combination hrel

theorem adjoin_y_eq_top {k K E : Type*} [Field k] [Field K] [Field E] [Algebra k K]
    [Algebra k E] [Algebra K E] [IsScalarTower k K E] {x y : E} {u : K}
    (hgen : IntermediateField.adjoin k {x, y} = ⊤) (hu : algebraMap K E u = x) :
    IntermediateField.adjoin K {y} = ⊤ := by
  rw [eq_top_iff]
  intro f _
  have hle : IntermediateField.adjoin k {x, y} ≤
      (IntermediateField.adjoin K {y}).restrictScalars k := by
    rw [IntermediateField.adjoin_le_iff]
    intro z hz
    rw [SetLike.mem_coe, IntermediateField.mem_restrictScalars]
    rcases hz with hz | hz
    · rw [hz, ← hu]; exact (IntermediateField.adjoin K {y}).algebraMap_mem _
    · rw [hz]; exact IntermediateField.mem_adjoin_simple_self _ _
  have hf : f ∈ IntermediateField.adjoin k {x, y} := by
    rw [hgen]; exact IntermediateField.mem_top
  exact (IntermediateField.mem_restrictScalars k).1 (hle hf)

/-- `[k(x, y) : K] ≤ 4` for a subfield `K` that contains `x`. -/
theorem finrank_le_four {k K E : Type*} [Field k] [Field K] [Field E] [Algebra k K] [Algebra k E]
    [Algebra K E] [IsScalarTower k K E] {t : k} {x y : E} {u : K}
    (hgen : IntermediateField.adjoin k {x, y} = ⊤)
    (hrel : x ^ 4 + y ^ 4 + 1 + algebraMap k E t * (x ^ 2 * y ^ 2 + y ^ 2 + x ^ 2) = 0)
    (hu : algebraMap K E u = x) : Module.finrank K E ≤ 4 := by
  have hqy := aeval_quarticPoly (k := k) hrel hu
  have hqm := quarticPoly_monic t u
  have hint : IsIntegral K y := ⟨_, hqm, hqy⟩
  have htop := adjoin_y_eq_top hgen hu
  rw [← IntermediateField.finrank_top', ← htop, IntermediateField.adjoin.finrank hint]
  exact (natDegree_le_of_dvd (minpoly.dvd _ _ hqy) hqm.ne_zero).trans (quarticPoly_natDegree t u).le

end degree

variable {k : Type*} [Field k] [IsAlgClosed k] {E : Type*} [Field E] [Algebra k E]
  [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E]
  [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- A function in `L(W - D)`, `deg (W - D) = 0`, gives the equivalence of `W` and `D`. -/
theorem sub_pdiv_eq {W D : Divisor (chart₁ k E) (chart₂ k E)} {f : E} (hf0 : f ≠ 0)
    (hfL : f ∈ L k E (W - D)) (hd : deg k (W - D) = 0) :
    W - pdiv (chart₁ k E) (chart₂ k E) f = D := by
  obtain ⟨A, hA⟩ : ∃ A, A = W - D := ⟨_, rfl⟩
  rw [← hA] at hfL hd
  have h6 : A - pdiv (chart₁ k E) (chart₂ k E) f = 0 := by
    refine eq_zero_of_deg_eq_zero (k := k) (dcoeff_le.2 fun p => ?_) ?_
    · have := (mem_L_iff_pord hf0).1 hfL p
      rw [Plucker.dcoeff_sub, Plucker.dcoeff_pdiv]
      have h0 : dcoeff (0 : Divisor (chart₁ k E) (chart₂ k E)) p = 0 := by
        rcases p with v | v <;> rfl
      rw [h0]; omega
    · have := deg_add (k := k) (A - pdiv (chart₁ k E) (chart₂ k E) f)
        (pdiv (chart₁ k E) (chart₂ k E) f)
      rw [sub_add_cancel, hd, deg_pdiv k E hf0] at this
      omega
  rw [hA, sub_right_comm, sub_eq_zero] at h6
  exact h6

/-- On a curve that is not a line, `ℓ(D) ≤ 1` when `deg D = 1`. -/
theorem finrank_le_one (hg : genus k E ≠ 0) {D : Divisor (chart₁ k E) (chart₂ k E)}
    (hD : deg k D = 1) : Module.finrank k (L k E D) ≤ 1 := by
  by_contra hlt
  push_neg at hlt
  haveI : FiniteDimensional k (L k E D) := (riemann k E D).1
  obtain ⟨f, hfL, hf0⟩ := (Submodule.ne_bot_iff _).1
    (Submodule.one_le_finrank_iff.1 (show 1 ≤ Module.finrank k (L k E D) by omega))
  set D' := D - pdiv (chart₁ k E) (chart₂ k E) f with hD'
  have hpos : 0 ≤ D' := dcoeff_le.2 fun p => by
    have := (mem_L_iff_pord hf0).1 hfL p
    rw [hD', Plucker.dcoeff_sub, Plucker.dcoeff_pdiv]
    have h0 : dcoeff (0 : Divisor (chart₁ k E) (chart₂ k E)) p = 0 := by rcases p with v | v <;> rfl
    rw [h0]; omega
  have hd : deg k D' = 1 := by
    have h1 := deg_add (k := k) D' (pdiv (chart₁ k E) (chart₂ k E) f)
    rw [hD', sub_add_cancel, hD, deg_pdiv k E hf0] at h1
    rw [hD']; omega
  have hl : Module.finrank k (L k E D') = Module.finrank k (L k E D) := by
    have := finrank_L_pdiv (k := k) D' hf0
    rw [hD', sub_add_cancel] at this
    rw [hD']; exact this.symm
  obtain ⟨h, hhL, hh⟩ := Hyperelliptic.exists_transcendental k E mem_range_of_isAlgClosed D' hpos
    (by omega)
  haveI : Fact (Transcendental k h) := ⟨hh⟩
  haveI := finiteDimensional_rebase (k := k) h
  have hr := Hyperelliptic.rank_coord_le (k := k) hpos (d := 1) (by rw [hd]; norm_num) hhL
  have h1 : Module.finrank (IntermediateField.adjoin k {h}) E = 1 := by
    rw [finrank_adjoin_simple]
    exact le_antisymm (Module.finrank_le_of_rank_le hr) Module.finrank_pos
  exact hg (genus_rational ⟨hh, IntermediateField.finrank_eq_one_iff_eq_top.1 h1⟩).1

/-- On a curve that is not a line, `ℓ(D) ≤ deg D` when `deg D ≥ 1`. -/
theorem finrank_le_deg (hg : genus k E ≠ 0) {D : Divisor (chart₁ k E) (chart₂ k E)}
    (hD : 1 ≤ deg k D) : (Module.finrank k (L k E D) : ℤ) ≤ deg k D := by
  obtain ⟨W, hRR, -, -⟩ := riemannRoch k E mem_range_of_isAlgClosed
  obtain ⟨P⟩ := nonempty_place₁ k E
  set p : Place (chart₁ k E) (chart₂ k E) := Sum.inl P
  set A := pointDiv k E p (deg k D - 1) with hA
  have hAd : deg k A = deg k D - 1 := by rw [hA, deg_pointDiv, placeDeg_eq_one]; ring
  have hA0 : 0 ≤ A := by
    rw [← pointDiv_zero (k := k) p]; exact pointDiv_mono p (by omega)
  have hd : deg k (D - A) = 1 := by
    have h1 := deg_add (k := k) (D - A) A
    rw [sub_add_cancel] at h1; omega
  have h1 := finrank_le_one hg hd
  have h2 := hRR D
  have h3 := hRR (D - A)
  haveI : FiniteDimensional k (L k E (W - (D - A))) := (riemann k E _).1
  have h4 := Submodule.finrank_mono (L_mono (k := k) (F := E)
    (show W - D ≤ W - (D - A) from sub_le_sub_left (sub_le_self D hA0) W))
  omega

variable [CharZero k]

/-- The coordinate functions are independent. -/
theorem IsQuartic.independent (hg : genus k E ≠ 0) {t : k} {x y : E} (h : IsQuartic k t x y) :
    LinearIndependent k ![1, x, y] := by
  rw [Fintype.linearIndependent_iff]
  intro c hc
  rw [Fin.sum_univ_three] at hc
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
    Matrix.tail_cons, Algebra.smul_def, mul_one] at hc
  have hc' : algebraMap k E (c 0) + algebraMap k E (c 1) * x + algebraMap k E (c 2) * y = 0 := hc
  have h2 : c 2 = 0 := by
    by_contra h2
    have h2' : algebraMap k E (c 2) ≠ 0 := (_root_.map_ne_zero _).2 h2
    have hy : y ∈ IntermediateField.adjoin k {x} := by
      have e : y = algebraMap k E (-(c 0) / c 2) + algebraMap k E (-(c 1) / c 2) * x := by
        rw [map_div₀, map_div₀, map_neg, map_neg]; simp only [div_eq_mul_inv]
        linear_combination (algebraMap k E (c 2))⁻¹ * hc' - y * mul_inv_cancel₀ h2'
      rw [e]
      exact add_mem (IntermediateField.algebraMap_mem _ _) (mul_mem
        (IntermediateField.algebraMap_mem _ _) (IntermediateField.mem_adjoin_simple_self k x))
    refine hg (genus_rational ⟨h.trans, ?_⟩).1
    rw [eq_top_iff, ← h.gen, IntermediateField.adjoin_le_iff]
    rintro z (rfl | rfl)
    · exact IntermediateField.mem_adjoin_simple_self k _
    · exact hy
  rw [h2, map_zero, zero_mul, add_zero] at hc'
  have h1 : c 1 = 0 := by
    by_contra h1
    refine h.trans ?_
    have h1' : algebraMap k E (c 1) ≠ 0 := (_root_.map_ne_zero _).2 h1
    have e : x = algebraMap k E (-(c 0) / c 1) := by
      rw [map_div₀, map_neg, div_eq_mul_inv]
      linear_combination (algebraMap k E (c 1))⁻¹ * hc' - x * mul_inv_cancel₀ h1'
    rw [e]; exact isAlgebraic_algebraMap _
  rw [h1, map_zero, zero_mul, add_zero] at hc'
  have h0 : c 0 = 0 := (_root_.map_eq_zero _).1 hc'
  intro i; fin_cases i <;> assumption

theorem IsQuartic.y_ne_zero {t : k} {x y : E} (h : IsQuartic k t x y) : y ≠ 0 := by
  rintro rfl
  refine h.trans ⟨X ^ 4 + C t * X ^ 2 + 1, ?_, ?_⟩
  · exact Monic.ne_zero (by monicity!)
  · simp only [map_add, map_mul, map_pow, aeval_X, aeval_C, map_one]
    linear_combination h.rel

set_option maxHeartbeats 800000 in
/-- **The canonical space of a quartic `𝒞_t`.** -/
theorem canonical (hg : genus k E = 3) {t : k} {y : E}
    (h : IsQuartic k t (algebraMap k[X] E X) y) :
    ∃ D : Divisor (chart₁ k E) (chart₂ k E),
      (∀ D' : Divisor (chart₁ k E) (chart₂ k E), (Module.finrank k (L k E D') : ℤ) -
        Module.finrank k (L k E (D - D')) = deg k D' + 1 - genus k E) ∧
      deg k D = 4 ∧ Module.finrank k (L k E D) = 3 ∧
      L k E D = Submodule.span k (Set.range ![1, algebraMap k[X] E X, y]) ∧
      Module.finrank (RatFunc k) E = 4 := by
  set x := algebraMap k[X] E X with hx
  have hg0 : genus k E ≠ 0 := by omega
  have hx0 : x ≠ 0 := fun h0 => h.trans (h0 ▸ isAlgebraic_zero)
  have hy0 := h.y_ne_zero
  set D := Hyperelliptic.poleDiv k E with hDdef
  have h1L : (1 : E) ∈ L k E D :=
    L_mono (Hyperelliptic.poleDiv_nonneg k E) (one_mem_L_zero' (k := k))
  have hxL : x ∈ L k E D := Hyperelliptic.x_mem_L_poleDiv k E
  have hyL : y ∈ L k E D := by
    rw [mem_L_iff_pord hy0]
    intro p
    have h1 := (mem_L_iff_pord (k := k) hx0).1 hxL p
    have h2 : 0 ≤ dcoeff D p := by
      have h0 : dcoeff (0 : Divisor (chart₁ k E) (chart₂ k E)) p = 0 := by
        rcases p with v | v <;> rfl
      rw [← h0]
      exact (dcoeff_le.1 (Hyperelliptic.poleDiv_nonneg k E)) p
    rcases lt_or_ge (pord p y) 0 with h3 | h3
    · have := pole_le (isNormVal_pord p) (pord_const' p) hx0 hy0 h.rel h3
      omega
    · omega
  have hspan : Submodule.span k (Set.range ![1, x, y]) ≤ L k E D := by
    rw [Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    fin_cases i <;> assumption
  have hsf : Module.finrank k (Submodule.span k (Set.range ![1, x, y])) = 3 := by
    rw [finrank_span_eq_card (h.independent hg0), Fintype.card_fin]
  haveI : FiniteDimensional k (L k E D) := (riemann k E D).1
  have h3 : 3 ≤ Module.finrank k (L k E D) := hsf ▸ Submodule.finrank_mono hspan
  -- the degree of `x`
  have hd4 := finrank_le_four (K := RatFunc k) (u := RatFunc.X) h.gen h.rel (by
    rw [hx, ← RatFunc.algebraMap_X, ← IsScalarTower.algebraMap_apply])
  have hdeg : deg k D = Module.finrank (RatFunc k) E := Hyperelliptic.deg_poleDiv k E
  obtain ⟨W, hRR, hW, hWg⟩ := riemannRoch k E mem_range_of_isAlgClosed
  have h5 := hRR D
  rw [hg] at h5 hW
  have hWD : deg k (W - D) = 4 - deg k D := by
    have := deg_add (k := k) (W - D) D
    rw [sub_add_cancel, hW] at this
    push_cast at this; omega
  have hd : deg k D = 4 := by
    by_contra hne
    have := finrank_le_deg hg0 (D := W - D) (by rw [hWD]; omega)
    push_cast at h5
    omega
  haveI : FiniteDimensional k (L k E (W - D)) := (riemann k E _).1
  obtain ⟨f, hfL, hf0⟩ := (Submodule.ne_bot_iff _).1
    (Submodule.one_le_finrank_iff.1
      (show 1 ≤ Module.finrank k (L k E (W - D)) by push_cast at h5; omega))
  have hWf : W - pdiv (chart₁ k E) (chart₂ k E) f = D :=
    sub_pdiv_eq hf0 hfL (by rw [hWD, hd]; norm_num)
  have hL3 : Module.finrank k (L k E D) = 3 := by
    have := finrank_L_pdiv (k := k) D hf0
    rw [← hWf, sub_add_cancel, hWg, hg] at this
    rw [← hWf]; exact this.symm
  refine ⟨D, fun D' => ?_, hd, hL3, ?_, by omega⟩
  · have := finrank_L_pdiv (k := k) (D - D') hf0
    rw [← hWf, show W - pdiv (chart₁ k E) (chart₂ k E) f - D' + pdiv (chart₁ k E) (chart₂ k E) f =
      W - D' by abel] at this
    rw [← hWf, ← this, hRR D']
  · exact (Submodule.eq_of_le_of_finrank_eq hspan (by rw [hsf, hL3])).symm

end RiemannRoch.KleinFourQuartic
