import QOU.Transcendental.MathlibExt.IdealLimit.TetraIntegralScaleOne

/-!
# The volume integral when the vertices go to the boundary, step 18 of 21: `tetraIntegral_scale₂`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.tetraIntegral_scale₂`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- Scaling the third vertex does not change the integral. -/
theorem tetraIntegral_scale₂ {a a' : cone Plane} {l : ℝ} (h : hermCoords a' = l • hermCoords a) (b c e : cone Plane) :
    tetraIntegral (hermCoords b) (hermCoords c) (hermCoords a') (hermCoords e) = tetraIntegral (hermCoords b) (hermCoords c) (hermCoords a) (hermCoords e) := by
  have k := tetraIntegral_five b c a' a e
  rw [tetraIntegral_eq_zero (x := hermCoords c) (y := hermCoords a') (z := hermCoords a) (w := hermCoords e) (by rw [h]; simp only [det4, Pi.smul_apply, smul_eq_mul]; ring),
    tetraIntegral_eq_zero (x := hermCoords b) (y := hermCoords a') (z := hermCoords a) (w := hermCoords e) (by rw [h]; simp only [det4, Pi.smul_apply, smul_eq_mul]; ring),
    tetraIntegral_eq_zero (x := hermCoords b) (y := hermCoords c) (z := hermCoords a') (w := hermCoords a) (by rw [h]; simp only [det4, Pi.smul_apply, smul_eq_mul]; ring)] at k
  linarith

end MathlibExt.GeneralLinear
