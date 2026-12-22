import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.PyAbc₁
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 22 of 37: `pz_abc₁`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 pz_abc₁
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)
theorem pz_abc₁ : pz (abc₁ A C) = fun _ _ z => A * cos z := by
  funext x y z; exact d_sin_add _ _ _
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
