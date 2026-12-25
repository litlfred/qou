import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.PzAbc₁
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 23 of 37: `px_abc₂`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 px_abc₂
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)
theorem px_abc₂ : px (abc₂ A B) = fun x _ _ => B * cos x := by
  funext x y z; exact d_sin_add _ _ _
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
