import QOU.Core.HyperbolicVolume.CriticalAngles
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The critical-point equation and the edge lengths: `two_sines`

A step of `EdgeIdentity.lean`.

Archimedean step: T3 two_sines
-/

set_option autoImplicit false

open Real

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

theorem two_sines (x y : ℝ) : cos (x - y) = cos (x + y) + 2 * (sin x * sin y) := by
  rw [cos_sub, cos_add]; ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
