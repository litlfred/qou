import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DSin
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 20 of 37: `px_abc₁`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 px_abc₁
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)

-- first partials
theorem px_abc₁ : px (abc₁ A C) = fun _ _ _ => 0 := by
  funext x y z; simp [px, abc₁]
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
