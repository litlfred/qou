import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 2 of 37: `deriv_neg_fun`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 deriv_neg_fun
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section

/-- `deriv` of a negated function, in the `fun a => -f a` form. -/
theorem deriv_neg_fun (f : ℝ → ℝ) (t : ℝ) : deriv (fun a => -f a) t = -deriv f t :=
  deriv.neg
end
end QOU.FluidDynamics.BeltramiSteadyEuler
