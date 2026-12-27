import QOU.Transcendental.MathlibExt.IdealLimit.TetraIntegralCycleSwap

/-!
# The volume integral when the vertices go to the boundary, step 16 of 21: `tetraIntegral_scale₀`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.tetraIntegral_scale₀`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- Scaling the first vertex does not change the integral. -/
theorem tetraIntegral_scale₀ {a a' : cone Plane} {l : ℝ} (h : hermCoords a' = l • hermCoords a) (b c e : cone Plane) :
    tetraIntegral (hermCoords a') (hermCoords b) (hermCoords c) (hermCoords e) = tetraIntegral (hermCoords a) (hermCoords b) (hermCoords c) (hermCoords e) := by
  have k := tetraIntegral_five a' a b c e
  rw [tetraIntegral_eq_zero (x := hermCoords a') (y := hermCoords a) (z := hermCoords c) (w := hermCoords e) (by rw [h]; simp only [det4, Pi.smul_apply, smul_eq_mul]; ring),
    tetraIntegral_eq_zero (x := hermCoords a') (y := hermCoords a) (z := hermCoords b) (w := hermCoords e) (by rw [h]; simp only [det4, Pi.smul_apply, smul_eq_mul]; ring),
    tetraIntegral_eq_zero (x := hermCoords a') (y := hermCoords a) (z := hermCoords b) (w := hermCoords c) (by rw [h]; simp only [det4, Pi.smul_apply, smul_eq_mul]; ring)] at k
  linarith

end MathlibExt.GeneralLinear
