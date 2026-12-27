import QOU.Transcendental.MathlibExt.IdealLimit.TetraIntegralScaleZero

/-!
# The volume integral when the vertices go to the boundary, step 17 of 21: `tetraIntegral_scale₁`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.tetraIntegral_scale₁`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- Scaling the second vertex does not change the integral. -/
theorem tetraIntegral_scale₁ {a a' : cone Plane} {l : ℝ} (h : hermCoords a' = l • hermCoords a) (b c e : cone Plane) :
    tetraIntegral (hermCoords b) (hermCoords a') (hermCoords c) (hermCoords e) = tetraIntegral (hermCoords b) (hermCoords a) (hermCoords c) (hermCoords e) := by
  have k := tetraIntegral_five b a' a c e
  rw [tetraIntegral_eq_zero (x := hermCoords a') (y := hermCoords a) (z := hermCoords c) (w := hermCoords e) (by rw [h]; simp only [det4, Pi.smul_apply, smul_eq_mul]; ring),
    tetraIntegral_eq_zero (x := hermCoords b) (y := hermCoords a') (z := hermCoords a) (w := hermCoords e) (by rw [h]; simp only [det4, Pi.smul_apply, smul_eq_mul]; ring),
    tetraIntegral_eq_zero (x := hermCoords b) (y := hermCoords a') (z := hermCoords a) (w := hermCoords c) (by rw [h]; simp only [det4, Pi.smul_apply, smul_eq_mul]; ring)] at k
  linarith

end MathlibExt.GeneralLinear
