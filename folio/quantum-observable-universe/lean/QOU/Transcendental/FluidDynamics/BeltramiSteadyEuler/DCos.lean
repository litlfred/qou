import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DAddCos

/-!
# `BeltramiSteadyEuler`, step 17 of 37: `d_cos`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 d_cos
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)
theorem d_cos (a t : ℝ) : deriv (fun s => a * cos s) t = -(a * sin t) := by
  rw [((hasDerivAt_cos t).const_mul a).deriv]; ring
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
