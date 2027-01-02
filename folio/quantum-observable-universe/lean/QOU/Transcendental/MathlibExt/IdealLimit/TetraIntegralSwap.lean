import QOU.Transcendental.MathlibExt.IdealLimit.TetraIntegralEqZero

/-!
# The volume integral when the vertices go to the boundary, step 13 of 21: `tetraIntegral_swap`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.tetraIntegral_swap`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- Exchanging the last two vertices changes the sign. -/
theorem tetraIntegral_swap (a b c e : cone Plane) : tetraIntegral (hermCoords a) (hermCoords b) (hermCoords e) (hermCoords c) = -tetraIntegral (hermCoords a) (hermCoords b) (hermCoords c) (hermCoords e) := by
  have h := tetraIntegral_five a b c e c
  rw [tetraIntegral_eq_zero (x := hermCoords b) (y := hermCoords c) (z := hermCoords e) (w := hermCoords c) (by simp only [det4]; ring),
    tetraIntegral_eq_zero (x := hermCoords a) (y := hermCoords c) (z := hermCoords e) (w := hermCoords c) (by simp only [det4]; ring),
    tetraIntegral_eq_zero (x := hermCoords a) (y := hermCoords b) (z := hermCoords c) (w := hermCoords c) (by simp only [det4]; ring)] at h
  linarith

end MathlibExt.GeneralLinear
