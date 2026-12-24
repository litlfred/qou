import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeIdentity
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The edge length as a logarithm of sines: `cofactor_angles`

A step of `EdgeLog.lean`.

Archimedean step: T3 cofactor_angles
-/

set_option autoImplicit false

open Real

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

/-- The cofactor of an edge, in the angles at a critical point. -/
theorem cofactor_angles {x y z w x' y' z' w' : ℝ}
    (hsum : x + y + (z + w) + (x' + y' + (z' + w')) = 2 * π) :
    (-cos (x' + x + (z' + w)) + -cos (x + y + (z + w)) * -cos (x' + y + (z' + z))) *
        (-cos (y' + x + (z' + z)) + -cos (x + y + (z + w)) * -cos (y' + y + (z' + w))) +
      (1 - (-cos (x + y + (z + w))) ^ 2) *
        (-cos (x' + y + (z' + z)) * -cos (y' + y + (z' + w)) + -cos (x' + y' + (z + w))) =
      cos (x - y) * cos (z' - w') + cos (x' - y') * cos (z - w) -
        cos (x + y + (z + w)) * (cos (x - y) * cos (x' - y') + cos (z - w) * cos (z' - w')) -
          sin (x + y + (z + w)) ^ 2 * cos (x' + y' + (z + w)) := by
  have pr : ∀ a b : ℝ, 2 * (cos a * cos b) = cos (a + b) + cos (a - b) := by
    intro a b; rw [cos_add, cos_sub]; ring
  have hM : x' + y' + x + y + z + w + 2 * z' = 2 * π + (z' - w') := by linarith
  have h1 : cos (x' + x + (z' + w)) * cos (y' + x + (z' + z)) +
      cos (x' + y + (z' + z)) * cos (y' + y + (z' + w)) =
        cos (x - y) * cos (z' - w') + cos (x' - y') * cos (z - w) := by
    have e1 := pr (x' + x + (z' + w)) (y' + x + (z' + z))
    have e2 := pr (x' + y + (z' + z)) (y' + y + (z' + w))
    rw [show x' + x + (z' + w) + (y' + x + (z' + z)) = (z' - w') + (x - y) + 2 * π by linarith,
      cos_add_two_pi, show x' + x + (z' + w) - (y' + x + (z' + z)) = (x' - y') - (z - w) by ring]
      at e1
    rw [show x' + y + (z' + z) + (y' + y + (z' + w)) = (z' - w') - (x - y) + 2 * π by linarith,
      cos_add_two_pi, show x' + y + (z' + z) - (y' + y + (z' + w)) = (x' - y') + (z - w) by ring]
      at e2
    have e3 := pr (z' - w') (x - y)
    have e4 := pr (x' - y') (z - w)
    linarith
  have h2 : cos (x' + x + (z' + w)) * cos (y' + y + (z' + w)) +
      cos (x' + y + (z' + z)) * cos (y' + x + (z' + z)) =
        cos (x - y) * cos (x' - y') + cos (z - w) * cos (z' - w') := by
    have e1 := pr (x' + x + (z' + w)) (y' + y + (z' + w))
    have e2 := pr (x' + y + (z' + z)) (y' + x + (z' + z))
    rw [show x' + x + (z' + w) + (y' + y + (z' + w)) = (z' - w') - (z - w) + 2 * π by linarith,
      cos_add_two_pi, show x' + x + (z' + w) - (y' + y + (z' + w)) = (x' - y') + (x - y) by ring]
      at e1
    rw [show x' + y + (z' + z) + (y' + x + (z' + z)) = (z' - w') + (z - w) + 2 * π by linarith,
      cos_add_two_pi, show x' + y + (z' + z) - (y' + x + (z' + z)) = (x' - y') - (x - y) by ring]
      at e2
    have e3 := pr (z' - w') (z - w)
    have e4 := pr (x' - y') (x - y)
    linarith
  have h3 := sin_sq_add_cos_sq (x + y + (z + w))
  linear_combination h1 - cos (x + y + (z + w)) * h2 + cos (x' + y' + (z + w)) * h3

end QOU.HyperbolicVolume.TruncatedTetrahedron
