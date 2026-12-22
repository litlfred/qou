import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.PxAbc₂
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 24 of 37: `py_abc₂`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 py_abc₂
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)
theorem py_abc₂ : py (abc₂ A B) = fun _ _ _ => 0 := by
  funext x y z; simp [py, abc₂]
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
