import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.PxConstMul
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 12 of 37: `py_const_mul`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 py_const_mul
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
theorem py_const_mul (c : ℝ) (f : SField) (x y z : ℝ) :
    py (fun a b d => c * f a b d) x y z = c * py f x y z := by
  simp only [py]; exact deriv_const_mul_field c
end
end QOU.FluidDynamics.BeltramiSteadyEuler
