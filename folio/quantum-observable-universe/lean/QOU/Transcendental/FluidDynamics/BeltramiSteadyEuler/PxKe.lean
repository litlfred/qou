import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivNegFun
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 3 of 37: `px_ke`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 px_ke
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section

section Lamb

variable (u : VField) (hu : u.SlicesDiff)
include hu

theorem px_ke (x y z : ℝ) :
    px u.ke x y z = u.u₁ x y z * px u.u₁ x y z + u.u₂ x y z * px u.u₂ x y z +
      u.u₃ x y z * px u.u₃ x y z :=
  deriv_half_sq_sum (fun a => u.u₁ a y z) (fun a => u.u₂ a y z) (fun a => u.u₃ a y z) x
    (hu _ (by simp) x y z).1 (hu _ (by simp) x y z).1 (hu _ (by simp) x y z).1
end Lamb
end
end QOU.FluidDynamics.BeltramiSteadyEuler
