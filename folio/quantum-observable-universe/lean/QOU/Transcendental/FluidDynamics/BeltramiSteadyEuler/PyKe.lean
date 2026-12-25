import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.PxKe
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 4 of 37: `py_ke`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 py_ke
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section Lamb
variable (u : VField) (hu : u.SlicesDiff)
include hu

theorem py_ke (x y z : ℝ) :
    py u.ke x y z = u.u₁ x y z * py u.u₁ x y z + u.u₂ x y z * py u.u₂ x y z +
      u.u₃ x y z * py u.u₃ x y z :=
  deriv_half_sq_sum (fun b => u.u₁ x b z) (fun b => u.u₂ x b z) (fun b => u.u₃ x b z) y
    (hu _ (by simp) x y z).2.1 (hu _ (by simp) x y z).2.1 (hu _ (by simp) x y z).2.1
end Lamb
end
end QOU.FluidDynamics.BeltramiSteadyEuler
