import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.BeltramiSteadyEuler
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 11 of 37: `px_const_mul`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 px_const_mul
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section Lamb
variable (u : VField) (hu : u.SlicesDiff)
include hu

end Lamb

/-! ### Time-dependent Navier–Stokes -/

/-- Scaling a field by a constant. -/
def VField.smul (c : ℝ) (u : VField) : VField :=
  ⟨fun x y z => c * u.u₁ x y z, fun x y z => c * u.u₂ x y z, fun x y z => c * u.u₃ x y z⟩

theorem px_const_mul (c : ℝ) (f : SField) (x y z : ℝ) :
    px (fun a b d => c * f a b d) x y z = c * px f x y z := by
  simp only [px]; exact deriv_const_mul_field c
end
end QOU.FluidDynamics.BeltramiSteadyEuler
