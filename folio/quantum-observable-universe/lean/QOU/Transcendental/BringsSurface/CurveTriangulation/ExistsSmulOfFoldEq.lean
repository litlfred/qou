import QOU.Transcendental.BringsSurface.CurveTriangulation.Heron

/-!
# Triangles of the same shape and orientation are similar

Archimedean step: T3 `exists_smul_of_fold_eq`
-/

set_option autoImplicit false

namespace QOU.Brings.TriangleFold

open Complex ComplexConjugate

/-- **A triangle is determined by its shape and orientation.** -/
theorem exists_smul_of_fold_eq {P Q P' Q' : ℂ} (h : P ≠ 0 ∨ Q ≠ 0) (h' : P' ≠ 0 ∨ Q' ≠ 0)
    (hf : fold P' Q' = fold P Q) (ha : 0 ≤ area P Q) (ha' : 0 ≤ area P' Q') :
    ∃ c : ℂ, c ≠ 0 ∧ P' = c * P ∧ Q' = c * Q := by
  have hS := perim_pos h
  have hS' := perim_pos h'
  set s := perim P' Q' / perim P Q with hs
  have hs0 : 0 < s := div_pos hS' hS
  have hsS : perim P' Q' = s * perim P Q := by rw [hs]; field_simp
  obtain ⟨a1, a2, a3⟩ := sides h
  obtain ⟨b1, b2, b3⟩ := sides h'
  rw [hf, hsS, mul_assoc] at b1 b2 b3
  have c1 : ‖P'‖ = s * ‖P‖ := by linear_combination b1 / 2 - s * a1 / 2
  have c2 : ‖Q'‖ = s * ‖Q‖ := by linear_combination b2 / 2 - s * a2 / 2
  have c3 : ‖P' - Q'‖ = s * ‖P - Q‖ := by linear_combination b3 / 2 - s * a3 / 2
  have hre : (P' * conj Q').re = s ^ 2 * (P * conj Q).re := by
    have h1 := re_cross P Q
    have h2 := re_cross P' Q'
    rw [c1, c2, c3] at h2
    linear_combination h2 / 2 - s ^ 2 * h1 / 2
  have har : area P' Q' = s ^ 2 * area P Q := by
    have h1 := heron h
    have h2 := heron h'
    rw [hf, hsS] at h2
    refine (sq_eq_sq₀ ha' (by positivity)).1 ?_
    linear_combination h2 / 4 - s ^ 4 * h1 / 4
  have hcr : P' * conj Q' = ((s ^ 2 : ℝ) : ℂ) * (P * conj Q) := by
    apply Complex.ext
    · rw [re_ofReal_mul]; exact hre
    · rw [im_ofReal_mul]; exact har
  by_cases hQ : Q = 0
  · have hQ' : Q' = 0 := by rw [← norm_eq_zero, c2, hQ, norm_zero, mul_zero]
    have hP : P ≠ 0 := h.resolve_right (fun h => h hQ)
    have hP' : P' ≠ 0 := h'.resolve_right (fun h => h hQ')
    exact ⟨P' / P, div_ne_zero hP' hP, (div_mul_cancel₀ _ hP).symm, by rw [hQ', hQ, mul_zero]⟩
  · have hQ' : Q' ≠ 0 := by
      rw [← norm_ne_zero_iff, c2]; exact mul_ne_zero hs0.ne' (norm_ne_zero_iff.2 hQ)
    refine ⟨Q' / Q, div_ne_zero hQ' hQ, ?_, (div_mul_cancel₀ _ hQ).symm⟩
    have hn : Q' * conj Q' = ((s ^ 2 : ℝ) : ℂ) * (Q * conj Q) := by
      rw [mul_conj, mul_conj, normSq_eq_norm_sq, normSq_eq_norm_sq, c2]; push_cast; ring
    have hcQ : conj Q ≠ 0 := (map_ne_zero _).2 hQ
    have hcQ' : conj Q' ≠ 0 := (map_ne_zero _).2 hQ'
    have hk : P' * Q * (conj Q' * conj Q) = Q' * P * (conj Q' * conj Q) := by
      linear_combination (Q * conj Q) * hcr - (P * conj Q) * hn
    have := mul_right_cancel₀ (mul_ne_zero hcQ' hcQ) hk
    field_simp; exact this

end QOU.Brings.TriangleFold
