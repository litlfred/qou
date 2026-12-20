import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.Lamb₁
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 7 of 37: `lamb₂`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 lamb₂
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section Lamb
variable (u : VField) (hu : u.SlicesDiff)
include hu

theorem lamb₂ (x y z : ℝ) :
    u.adv u.u₂ x y z = py u.ke x y z -
      (u.u₃ x y z * u.curl₁ x y z - u.u₁ x y z * u.curl₃ x y z) := by
  rw [py_ke u hu]; simp only [VField.adv, VField.curl₁, VField.curl₃]; ring
end Lamb
end
end QOU.FluidDynamics.BeltramiSteadyEuler
