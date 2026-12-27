import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.NormGradCosh
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.FrameVelCoshDist

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: `hasDerivAt_dist`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

Archimedean step: T3 `hasDerivAt_dist`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable {γ : ℝ → H3} {u : T3} {s : ℝ}

/-- **`gradDist` is the gradient of the distance.** -/
theorem hasDerivAt_dist (h : FrameVel γ u s) {x : H3} (hne : x ≠ γ s) :
    HasDerivAt (fun r => dist x (γ r)) ⟪gradDist x (γ s), u⟫ s := by
  have hd : 0 < dist x (γ s) := dist_pos.2 hne
  have hs : 0 < sinh (dist x (γ s)) := sinh_pos_iff.2 hd
  have e1 : ∀ r, dist x (γ r)
      = log (cosh (dist x (γ r)) + √(cosh (dist x (γ r)) ^ 2 - 1)) := fun r => by
    rw [← sinh_sq, sqrt_sq (sinh_nonneg_iff.2 dist_nonneg), cosh_add_sinh, log_exp]
  have hc := h.cosh_dist x
  have hsq : cosh (dist x (γ s)) ^ 2 - 1 = sinh (dist x (γ s)) ^ 2 := (sinh_sq _).symm
  have h1 : HasDerivAt (fun r => cosh (dist x (γ r)) ^ 2 - 1)
      (2 * cosh (dist x (γ s)) * ⟪gradCosh x (γ s), u⟫) s := by
    simpa using (hc.pow 2).sub_const 1
  have h2 := h1.sqrt (by rw [hsq]; positivity)
  have hcs := cosh_add_sinh (dist x (γ s))
  have h3 := (hc.add h2).log (by
    simp only [Pi.add_apply]
    rw [hsq, sqrt_sq hs.le, hcs]; exact (exp_pos _).ne')
  have h4 : (fun r => dist x (γ r)) = fun r => log ((fun r => cosh (dist x (γ r))) r
      + (fun r => √(cosh (dist x (γ r)) ^ 2 - 1)) r) := funext e1
  rw [h4]
  convert h3 using 1
  simp only [Pi.add_apply]
  rw [hsq, sqrt_sq hs.le, gradDist, real_inner_smul_left, norm_gradCosh]
  have hcp := cosh_pos (dist x (γ s))
  field_simp
  ring

end QOU.FluidDynamics.H3
