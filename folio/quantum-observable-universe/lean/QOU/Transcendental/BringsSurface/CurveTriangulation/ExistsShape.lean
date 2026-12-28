import QOU.Transcendental.BringsSurface.CurveTriangulation.ExistsActEq
import Mathlib.FieldTheory.IsAlgClosed.Basic

/-!
# Every shape occurs on the curve

Archimedean step: T3 `IsModel.exists_shape`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- Every shape occurs. -/
theorem IsModel.exists_shape (h : IsModel E) {t : Fin 3 → ℝ} (ht : t ∈ stdSimplex ℝ (Fin 3)) :
    ∃ x, 0 ≤ orient (E x) ∧ shape (E x) = t := by
  obtain ⟨P, Q, h0, hA, hf⟩ := exists_fold_eq ht
  obtain ⟨a, ha⟩ := IsAlgClosed.exists_pow_nat_eq (P / -256) (n := 5) (by norm_num)
  obtain ⟨b, hb⟩ := IsAlgClosed.exists_pow_nat_eq (Q / 3125) (n := 4) (by norm_num)
  -- the five roots of `x⁵ + a x - b`
  obtain ⟨v, hv⟩ : ∃ v : Fin 5 → ℂ, ∀ x, ∏ i, (x - v i) = x ^ 5 + a * x - b := by
    let p : Polynomial ℂ := Polynomial.X ^ 5 + (Polynomial.C a * Polynomial.X - Polynomial.C b)
    have hlt : (Polynomial.C a * Polynomial.X - Polynomial.C b).degree < ((5 : ℕ) : WithBot ℕ) := by
      refine lt_of_le_of_lt (b := (1 : WithBot ℕ)) ?_ (by exact_mod_cast (by norm_num : (1 : ℕ) < 5))
      rw [sub_eq_add_neg, ← Polynomial.C_neg]
      exact Polynomial.degree_linear_le
    have hm : p.Monic := Polynomial.monic_X_pow_add hlt
    have hdeg : p.natDegree = 5 := by
      refine Polynomial.natDegree_eq_of_degree_eq_some ?_
      have h5 : (Polynomial.X ^ 5 : Polynomial ℂ).degree = ((5 : ℕ) : WithBot ℕ) := Polynomial.degree_X_pow 5
      rw [Polynomial.degree_add_eq_left_of_degree_lt (h5 ▸ hlt), h5]
    have hcard : Multiset.card p.roots = 5 := by
      rw [← hdeg]; exact Polynomial.splits_iff_card_roots.1 (IsAlgClosed.splits p)
    obtain ⟨l, hl⟩ : ∃ l : List ℂ, (l : Multiset ℂ) = p.roots := Quot.exists_rep p.roots
    have hlen : l.length = 5 := by rw [← hcard, ← hl]; rfl
    let v : Fin 5 → ℂ := fun i => l.get (i.cast hlen.symm)
    have hv : ∀ x, ∏ i, (x - v i) = x ^ 5 + a * x - b := by
      intro x
      have h1 : p = (p.roots.map fun r => Polynomial.X - Polynomial.C r).prod :=
        Polynomial.eq_prod_roots_of_monic_of_splits_id hm (IsAlgClosed.splits p)
      have h2 : p.eval x = ∏ i, (x - v i) := by
        have h3 : ∏ i, (x - v i) = (l.map fun r => x - r).prod := by
          rw [← (finCongr hlen).prod_comp, ← Fin.prod_univ_fun_getElem]; rfl
        rw [h1, Polynomial.eval_multiset_prod, Multiset.map_map, ← hl, h3]
        simp
      rw [← h2]; simp [p]; ring
    exact ⟨v, hv⟩
  obtain ⟨hB, h4, h5⟩ := isB_of_prod_sub hv
  have hP : formP v = P := by rw [formP, h4, ha]; ring
  have hQ : formQ v = Q := by rw [formQ, h5, hb]; ring
  have hv : v ≠ 0 := by
    rintro rfl
    rcases h0 with h0 | h0
    · exact h0 (by rw [← hP]; simp [formP, e4])
    · exact h0 (by rw [← hQ]; simp [formQ, e5])
  obtain ⟨x, c, hc, hx⟩ := h.surj v hv hB
  refine ⟨x, ?_, ?_⟩
  · rw [← (invariant_smul (E x) hc).2, ← hx, orient, hP, hQ]; positivity
  · rw [← (invariant_smul (E x) hc).1, ← hx, shape, hP, hQ, hf]

end QOU.Brings.CurveChambers
