import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.PyConstMul
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 13 of 37: `pz_const_mul`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 pz_const_mul
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
theorem pz_const_mul (c : ℝ) (f : SField) (x y z : ℝ) :
    pz (fun a b d => c * f a b d) x y z = c * pz f x y z := by
  simp only [pz]; exact deriv_const_mul_field c
end
end QOU.FluidDynamics.BeltramiSteadyEuler
