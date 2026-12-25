import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.AbcPeriodic
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DSinAdd

/-!
# `BeltramiSteadyEuler`, step 34 of 37: `abc_nonzero`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abc_nonzero
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)

/-- Non-vacuity: the ABC field with `A = B = C = 1` is not identically zero. -/
theorem abc_nonzero : (abc 1 1 1).u₁ 0 0 0 = 1 := by simp [abc, abc₁]
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
