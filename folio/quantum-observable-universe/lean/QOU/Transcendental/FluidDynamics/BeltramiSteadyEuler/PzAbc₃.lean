import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.PyAbc₃
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 28 of 37: `pz_abc₃`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 pz_abc₃
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)
theorem pz_abc₃ : pz (abc₃ B C) = fun _ _ _ => 0 := by
  funext x y z; simp [pz, abc₃]
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
