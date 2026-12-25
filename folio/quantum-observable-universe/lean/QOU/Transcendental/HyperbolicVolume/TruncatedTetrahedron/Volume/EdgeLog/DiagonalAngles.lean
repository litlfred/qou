import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeIdentity
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The edge length as a logarithm of sines: `diagonal_angles`

A step of `EdgeLog.lean`.

Archimedean step: T3 diagonal_angles
-/

set_option autoImplicit false

open Real

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

/-- The diagonal cofactor, as a product of four sines. -/
theorem diagonal_angles (a b c : ℝ) :
    1 - (-cos (2 * a)) ^ 2 - (-cos (2 * b)) ^ 2 - (-cos (2 * c)) ^ 2 -
      2 * -cos (2 * a) * -cos (2 * b) * -cos (2 * c) =
        4 * (sin (a + b + c) * (sin (b + c - a) * sin (a + c - b) * sin (a + b - c))) := by
  have e1 : 2 * (sin (a + b + c) * sin (b + c - a)) = cos (2 * a) - cos (2 * b + 2 * c) := by
    rw [show 2 * a = (a + b + c) - (b + c - a) by ring,
      show 2 * b + 2 * c = (a + b + c) + (b + c - a) by ring,
      cos_sub (a + b + c), cos_add (a + b + c)]; ring
  have e2 : 2 * (sin (a + c - b) * sin (a + b - c)) = cos (2 * b - 2 * c) - cos (2 * a) := by
    rw [← cos_neg (2 * b - 2 * c), show -(2 * b - 2 * c) = (a + c - b) - (a + b - c) by ring,
      show 2 * a = (a + c - b) + (a + b - c) by ring, cos_sub (a + c - b),
      cos_add (a + c - b)]; ring
  have h1 := sin_sq_add_cos_sq (2 * b)
  have h2 := sin_sq_add_cos_sq (2 * c)
  calc _ = (cos (2 * a) - cos (2 * b + 2 * c)) * (cos (2 * b - 2 * c) - cos (2 * a)) := by
        rw [cos_add, cos_sub]
        linear_combination (-sin (2 * c) ^ 2) * h1 + (cos (2 * b) ^ 2 - 1) * h2
    _ = _ := by rw [← e1, ← e2]; ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
