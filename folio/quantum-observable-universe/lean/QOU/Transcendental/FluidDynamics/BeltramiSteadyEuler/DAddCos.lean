import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DSinAdd

/-!
# `BeltramiSteadyEuler`, step 16 of 37: `d_add_cos`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 d_add_cos
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)
theorem d_add_cos (k a t : ℝ) : deriv (fun s => k + a * cos s) t = -(a * sin t) := by
  rw [(((hasDerivAt_cos t).const_mul a).const_add k).deriv]; ring
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
