import QOU.Core.HyperbolicVolume.CriticalAngles
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The critical-point equation and the edge lengths: `four_sines`

A step of `EdgeIdentity.lean`.

Archimedean step: T3 four_sines
-/

set_option autoImplicit false

open Real

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

/-- Four sines, as a quadratic form in two cosines. -/
theorem four_sines (x y z w : ℝ) :
    4 * (sin (x + z) * sin (y + w) * (sin (x + w) * sin (y + z))) =
      cos (x - y) ^ 2 + cos (z - w) ^ 2 -
        2 * cos (x + y + (z + w)) * cos (x - y) * cos (z - w) - sin (x + y + (z + w)) ^ 2 := by
  have h1 : 2 * (sin (x + z) * sin (y + w)) =
      cos ((x - y) + (z - w)) - cos (x + y + (z + w)) := by
    rw [show (x - y) + (z - w) = (x + z) - (y + w) by ring,
      show x + y + (z + w) = (x + z) + (y + w) by ring, cos_sub, cos_add (x + z)]; ring
  have h2 : 2 * (sin (x + w) * sin (y + z)) =
      cos ((x - y) - (z - w)) - cos (x + y + (z + w)) := by
    rw [show (x - y) - (z - w) = (x + w) - (y + z) by ring,
      show x + y + (z + w) = (x + w) + (y + z) by ring, cos_sub, cos_add (x + w)]; ring
  rw [cos_add (x - y)] at h1
  rw [cos_sub (x - y)] at h2
  have s1 := sin_sq_add_cos_sq (x - y)
  have s2 := sin_sq_add_cos_sq (z - w)
  have s3 := sin_sq_add_cos_sq (x + y + (z + w))
  calc _ = (2 * (sin (x + z) * sin (y + w))) * (2 * (sin (x + w) * sin (y + z))) := by ring
    _ = _ := by
      rw [h1, h2]
      linear_combination (-sin (z - w) ^ 2) * s1 + (cos (x - y) ^ 2 - 1) * s2 + s3

end QOU.HyperbolicVolume.TruncatedTetrahedron
