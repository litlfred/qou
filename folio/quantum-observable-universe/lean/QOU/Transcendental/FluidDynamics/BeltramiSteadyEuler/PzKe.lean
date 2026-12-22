import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.PyKe
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 5 of 37: `pz_ke`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 pz_ke
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section Lamb
variable (u : VField) (hu : u.SlicesDiff)
include hu

theorem pz_ke (x y z : ℝ) :
    pz u.ke x y z = u.u₁ x y z * pz u.u₁ x y z + u.u₂ x y z * pz u.u₂ x y z +
      u.u₃ x y z * pz u.u₃ x y z :=
  deriv_half_sq_sum (fun c => u.u₁ x y c) (fun c => u.u₂ x y c) (fun c => u.u₃ x y c) z
    (hu _ (by simp) x y z).2.2 (hu _ (by simp) x y z).2.2 (hu _ (by simp) x y z).2.2
end Lamb
end
end QOU.FluidDynamics.BeltramiSteadyEuler
