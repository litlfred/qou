import QOU.Transcendental.BringsSurface.CurveTriangulation.ExistsSmulOfFoldEq

/-!
# Every shape occurs

Archimedean step: T3 `exists_fold_eq`
-/

set_option autoImplicit false

namespace QOU.Brings.TriangleFold

open Complex ComplexConjugate

/-- **Every shape occurs.** -/
theorem exists_fold_eq {t : Fin 3 → ℝ} (ht : t ∈ stdSimplex ℝ (Fin 3)) :
    ∃ P Q : ℂ, (P ≠ 0 ∨ Q ≠ 0) ∧ 0 ≤ area P Q ∧ fold P Q = t := by
  have h0 := ht.1 0
  have h1 := ht.1 1
  have h2 := ht.1 2
  have hsum := ht.2
  rw [Fin.sum_univ_three] at hsum
  rcases (add_nonneg h0 h2).eq_or_lt with hz | hpos
  · have e0 : t 0 = 0 := by linarith
    have e2 : t 2 = 0 := by linarith
    have e1 : t 1 = 1 := by linarith
    refine ⟨1, 0, .inl one_ne_zero, by simp [area], ?_⟩
    funext i
    fin_cases i <;> simp [fold, perim, e0, e1, e2]
  set r := √(t 0 * t 1 * t 2) with hr
  have hr2 : r ^ 2 = t 0 * t 1 * t 2 := Real.sq_sqrt (mul_nonneg (mul_nonneg h0 h1) h2)
  set u := t 0 + t 2 with hu
  let P : ℂ := ⟨(t 2 - t 0 * t 1) / u, 2 * r / u⟩
  let Q : ℂ := (u : ℂ)
  have e1 : t 1 = 1 - t 0 - t 2 := by linarith
  have nQ : ‖Q‖ = u := by simp [Q, abs_of_pos hpos]
  have nP : ‖P‖ = t 1 + t 2 := by
    rw [← sq_eq_sq₀ (norm_nonneg _) (by positivity), ← normSq_eq_norm_sq, normSq_apply]
    simp only [P]; field_simp
    rw [e1] at hr2 ⊢; rw [hu]; linear_combination 4 * hr2
  have nPQ : ‖P - Q‖ = t 0 + t 1 := by
    rw [← sq_eq_sq₀ (norm_nonneg _) (by positivity), ← normSq_eq_norm_sq, normSq_apply]
    simp only [P, Q, sub_re, sub_im, ofReal_re, ofReal_im, sub_zero]; field_simp
    rw [e1] at hr2 ⊢; rw [hu]; linear_combination 4 * hr2
  have hper : perim P Q = 2 := by rw [perim, nP, nQ, nPQ, hu]; linarith
  refine ⟨P, Q, .inr (by simp [Q, hpos.ne']), ?_, ?_⟩
  · have : area P Q = 2 * r := by
      simp only [area, P, Q, mul_im, conj_ofReal, ofReal_re, ofReal_im]; field_simp; ring
    rw [this]; positivity
  · funext i
    fin_cases i <;>
    · simp only [fold, hper, nP, nQ, nPQ, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      rw [hu]; ring

end QOU.Brings.TriangleFold
