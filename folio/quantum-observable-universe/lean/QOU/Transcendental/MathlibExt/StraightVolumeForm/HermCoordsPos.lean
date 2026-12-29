import QOU.Transcendental.MathlibExt.StraightVolumeForm.DetFormEq

/-!
# The standard three-form on the plane is the hyperbolic volume form, step 3 of 5: `hermCoords_pos`

The overview is in `QOU.Transcendental.MathlibExt.StraightVolumeForm`.

Archimedean step: T3 `MathlibExt.GeneralLinear.hermCoords_pos`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex

/-- The coordinates of a positive operator: the diagonal and the determinant are positive. -/
theorem hermCoords_pos {a : Herm Plane} (ha : a ∈ squares Plane) : 0 < hermCoords a 0 ∧ 0 < hermCoords a 1 ∧ 0 < detForm (hermCoords a) := by
  obtain ⟨g, hg⟩ := ha
  have h (i j : Fin 2) : matEntry a i j = matEntry g i 0 * star (matEntry g j 0) + matEntry g i 1 * star (matEntry g j 1) := by
    rw [show matEntry a i j = matEntry ((g : Plane) * star (g : Plane)) i j from congrArg (fun x => matEntry x i j) hg, matEntry_mul, matEntry_star, matEntry_star]
  have hD : matEntry g 0 0 * matEntry g 1 1 - matEntry g 0 1 * matEntry g 1 0 ≠ 0 := by
    intro h0
    have e (i j : Fin 2) := congrArg (fun a => matEntry a i j) g.mul_inv
    simp only [matEntry_mul, matEntry_one] at e
    have e00 := e 0 0
    have e01 := e 0 1
    have e10 := e 1 0
    have e11 := e 1 1
    simp only [Fin.isValue, if_true, zero_ne_one, one_ne_zero, if_false] at e00 e01 e10 e11
    refine one_ne_zero (α := ℂ) ?_
    linear_combination (matEntry (g⁻¹ : Planeˣ) 0 0 * matEntry (g⁻¹ : Planeˣ) 1 1 - matEntry (g⁻¹ : Planeˣ) 0 1 * matEntry (g⁻¹ : Planeˣ) 1 0) * h0 -
      (matEntry g 0 0 * matEntry (g⁻¹ : Planeˣ) 0 0 + matEntry g 0 1 * matEntry (g⁻¹ : Planeˣ) 1 0) * e11 - e00 +
      (matEntry g 0 0 * matEntry (g⁻¹ : Planeˣ) 0 1 + matEntry g 0 1 * matEntry (g⁻¹ : Planeˣ) 1 1) * e10
  have hq : ((detForm (hermCoords a) : ℝ) : ℂ) = (Complex.normSq (matEntry g 0 0 * matEntry g 1 1 - matEntry g 0 1 * matEntry g 1 0) : ℂ) := by
    rw [detForm_eq, h, h, h, h, ← Complex.mul_conj]
    simp only [map_sub, map_mul, Complex.star_def]
    ring
  have hq' : detForm (hermCoords a) = Complex.normSq (matEntry g 0 0 * matEntry g 1 1 - matEntry g 0 1 * matEntry g 1 0) := Complex.ofReal_injective hq
  have hpos : 0 < detForm (hermCoords a) := by rw [hq']; exact Complex.normSq_pos.2 hD
  have h0 : 0 ≤ hermCoords a 0 := by
    have : (hermCoords a 0 : ℂ) = (Complex.normSq (matEntry g 0 0) + Complex.normSq (matEntry g 0 1) : ℝ) := by
      rw [← (matEntry_herm a).1, h]; push_cast; rw [← Complex.mul_conj, ← Complex.mul_conj]; rfl
    rw [Complex.ofReal_injective this]
    exact add_nonneg (Complex.normSq_nonneg _) (Complex.normSq_nonneg _)
  have h1 : 0 ≤ hermCoords a 1 := by
    have : (hermCoords a 1 : ℂ) = (Complex.normSq (matEntry g 1 0) + Complex.normSq (matEntry g 1 1) : ℝ) := by
      rw [← (matEntry_herm a).2.1, h]; push_cast; rw [← Complex.mul_conj, ← Complex.mul_conj]; rfl
    rw [Complex.ofReal_injective this]
    exact add_nonneg (Complex.normSq_nonneg _) (Complex.normSq_nonneg _)
  have hm : 0 < hermCoords a 0 * hermCoords a 1 := by
    have := hpos
    unfold detForm at this
    nlinarith [sq_nonneg (hermCoords a 2), sq_nonneg (hermCoords a 3)]
  exact ⟨h0.lt_of_ne fun h => by rw [← h, zero_mul] at hm; exact lt_irrefl _ hm,
    h1.lt_of_ne fun h => by rw [← h, mul_zero] at hm; exact lt_irrefl _ hm, hpos⟩

end MathlibExt.GeneralLinear
