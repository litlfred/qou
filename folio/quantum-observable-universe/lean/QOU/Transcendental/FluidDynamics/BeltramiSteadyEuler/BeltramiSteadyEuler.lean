import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.BeltramiAdvGrad
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 10 of 37: `beltrami_steady_euler`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 beltrami_steady_euler
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section Lamb
variable (u : VField) (hu : u.SlicesDiff)
include hu

/-- **Steady Euler.** A divergence-free Beltrami field solves steady Euler,
`(u·∇)u + ∇p = 0` and `div u = 0`, with `p = −|u|²/2`. -/
theorem beltrami_steady_euler {lam : ℝ} (hb : u.IsBeltrami lam)
    (hdiv : ∀ x y z, u.div x y z = 0) (x y z : ℝ) :
    u.div x y z = 0 ∧
    u.adv u.u₁ x y z + px (fun a b c => -u.ke a b c) x y z = 0 ∧
    u.adv u.u₂ x y z + py (fun a b c => -u.ke a b c) x y z = 0 ∧
    u.adv u.u₃ x y z + pz (fun a b c => -u.ke a b c) x y z = 0 := by
  obtain ⟨g1, g2, g3⟩ := beltrami_adv_grad u hu hb x y z
  refine ⟨hdiv x y z, ?_, ?_, ?_⟩
  · simp only [px] at g1 ⊢; rw [deriv_neg_fun, g1]; ring
  · simp only [py] at g2 ⊢; rw [deriv_neg_fun, g2]; ring
  · simp only [pz] at g3 ⊢; rw [deriv_neg_fun, g3]; ring
end Lamb
end
end QOU.FluidDynamics.BeltramiSteadyEuler
