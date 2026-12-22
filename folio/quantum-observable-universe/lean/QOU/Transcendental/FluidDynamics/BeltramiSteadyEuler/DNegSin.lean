import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DCos

/-!
# `BeltramiSteadyEuler`, step 18 of 37: `d_neg_sin`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 d_neg_sin
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)
theorem d_neg_sin (a t : ℝ) : deriv (fun s => -(a * sin s)) t = -(a * cos t) :=
  ((hasDerivAt_sin t).const_mul a).neg.deriv
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
