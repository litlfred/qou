import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.PyAbc₂
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 25 of 37: `pz_abc₂`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 pz_abc₂
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)
theorem pz_abc₂ : pz (abc₂ A B) = fun _ _ z => -(A * sin z) := by
  funext x y z; exact d_add_cos _ _ _
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
