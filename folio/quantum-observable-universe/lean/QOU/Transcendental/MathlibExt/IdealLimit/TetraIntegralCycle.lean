import QOU.Transcendental.MathlibExt.IdealLimit.TetraIntegralSwap

/-!
# The volume integral when the vertices go to the boundary, step 14 of 21: `tetraIntegral_cycle`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.tetraIntegral_cycle`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- A cyclic permutation of the last three vertices does not change the integral. -/
theorem tetraIntegral_cycle (a b c e : cone Plane) : tetraIntegral (hermCoords a) (hermCoords c) (hermCoords e) (hermCoords b) = tetraIntegral (hermCoords a) (hermCoords b) (hermCoords c) (hermCoords e) := by
  have h := tetraIntegral_five a b c e b
  rw [tetraIntegral_eq_zero (x := hermCoords b) (y := hermCoords c) (z := hermCoords e) (w := hermCoords b) (by simp only [det4]; ring),
    tetraIntegral_eq_zero (x := hermCoords a) (y := hermCoords b) (z := hermCoords e) (w := hermCoords b) (by simp only [det4]; ring),
    tetraIntegral_eq_zero (x := hermCoords a) (y := hermCoords b) (z := hermCoords c) (w := hermCoords b) (by simp only [det4]; ring)] at h
  linarith

end MathlibExt.GeneralLinear
