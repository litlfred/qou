import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.PxAbc₁
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 21 of 37: `py_abc₁`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 py_abc₁
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)
theorem py_abc₁ : py (abc₁ A C) = fun _ y _ => -(C * sin y) := by
  funext x y z; exact d_add_cos _ _ _
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
