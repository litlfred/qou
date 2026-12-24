import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.PzAbc₂
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 26 of 37: `px_abc₃`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 px_abc₃
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)
theorem px_abc₃ : px (abc₃ B C) = fun x _ _ => -(B * sin x) := by
  funext x y z; exact d_add_cos _ _ _
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
