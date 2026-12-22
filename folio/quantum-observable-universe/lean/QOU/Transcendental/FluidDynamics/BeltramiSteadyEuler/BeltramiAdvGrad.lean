import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.Lamb₃
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 9 of 37: `beltrami_adv_grad`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 beltrami_adv_grad
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section Lamb
variable (u : VField) (hu : u.SlicesDiff)
include hu

/-- For a Beltrami field the advection is a pure gradient: `(u·∇)u = ∇(|u|²/2)`. -/
theorem beltrami_adv_grad {lam : ℝ} (hb : u.IsBeltrami lam) (x y z : ℝ) :
    u.adv u.u₁ x y z = px u.ke x y z ∧ u.adv u.u₂ x y z = py u.ke x y z ∧
      u.adv u.u₃ x y z = pz u.ke x y z := by
  obtain ⟨h1, h2, h3⟩ := hb x y z
  refine ⟨?_, ?_, ?_⟩
  · rw [lamb₁ u hu, h2, h3]; ring
  · rw [lamb₂ u hu, h1, h3]; ring
  · rw [lamb₃ u hu, h1, h2]; ring
end Lamb
end
end QOU.FluidDynamics.BeltramiSteadyEuler
