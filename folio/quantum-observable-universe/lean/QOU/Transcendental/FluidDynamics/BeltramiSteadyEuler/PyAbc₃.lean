import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.PxAbc₃
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 27 of 37: `py_abc₃`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 py_abc₃
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)
theorem py_abc₃ : py (abc₃ B C) = fun _ y _ => C * cos y := by
  funext x y z; exact d_sin_add _ _ _
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
