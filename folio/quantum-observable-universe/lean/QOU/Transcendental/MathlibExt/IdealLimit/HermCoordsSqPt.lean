import QOU.Transcendental.MathlibExt.IdealLimit.CoeActPt

/-!
# The volume integral when the vertices go to the boundary, step 7 of 21: `hermCoords_sqPt`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.hermCoords_sqPt`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The coordinates of `b b*` are the sum over the two columns of `b`. -/
theorem hermCoords_sqPt (b : Planeˣ) : hermCoords (sqPt b) = rankOne (colVec b 0) + rankOne (colVec b 1) := by
  have h (i j : Fin 2) : matEntry ((sqPt b : Herm Plane) : Plane) i j = matEntry b i 0 * star (matEntry b j 0) + matEntry b i 1 * star (matEntry b j 1) := by
    rw [sqPt, coe_actPt, show (((⟨1, one_mem_squares⟩ : cone Plane) : Herm Plane) : Plane) = 1 from coe_one, mul_one, matEntry_mul, matEntry_star, matEntry_star]
  funext i
  fin_cases i
  · change (matEntry ((sqPt b : Herm Plane) : Plane) 0 0).re = _
    rw [h]; simp [rankOne, colVec, Complex.normSq_apply]
  · change (matEntry ((sqPt b : Herm Plane) : Plane) 1 1).re = _
    rw [h]; simp [rankOne, colVec, Complex.normSq_apply]
  · change (matEntry ((sqPt b : Herm Plane) : Plane) 0 1).re = _
    rw [h]; simp [rankOne, colVec]
  · change (matEntry ((sqPt b : Herm Plane) : Plane) 0 1).im = _
    rw [h]; simp [rankOne, colVec]

end MathlibExt.GeneralLinear
