import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.Lamb₂
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 8 of 37: `lamb₃`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 lamb₃
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section Lamb
variable (u : VField) (hu : u.SlicesDiff)
include hu

theorem lamb₃ (x y z : ℝ) :
    u.adv u.u₃ x y z = pz u.ke x y z -
      (u.u₁ x y z * u.curl₂ x y z - u.u₂ x y z * u.curl₁ x y z) := by
  rw [pz_ke u hu]; simp only [VField.adv, VField.curl₁, VField.curl₂]; ring
end Lamb
end
end QOU.FluidDynamics.BeltramiSteadyEuler
