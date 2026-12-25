import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.PzKe
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 6 of 37: `lamb₁`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 lamb₁
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section Lamb
variable (u : VField) (hu : u.SlicesDiff)
include hu

/-- Lamb identity, first component: `((u·∇)u)₁ = ∂ₓ(|u|²/2) − (u × ω)₁`. -/
theorem lamb₁ (x y z : ℝ) :
    u.adv u.u₁ x y z = px u.ke x y z -
      (u.u₂ x y z * u.curl₃ x y z - u.u₃ x y z * u.curl₂ x y z) := by
  rw [px_ke u hu]; simp only [VField.adv, VField.curl₂, VField.curl₃]; ring
end Lamb
end
end QOU.FluidDynamics.BeltramiSteadyEuler
