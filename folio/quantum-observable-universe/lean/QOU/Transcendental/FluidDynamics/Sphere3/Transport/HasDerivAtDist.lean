import QOU.Transcendental.FluidDynamics.Sphere3.Transport.InnerComp
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.GradDist
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.SinDistPos
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.FrameVel

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `hasDerivAt_dist`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `hasDerivAt_dist`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- **`gradDist` is the gradient of the distance.** -/
theorem hasDerivAt_dist {γ : ℝ → S3} {u : T3} {s : ℝ} (h : FrameVel γ u s) {x : S3} (hne : x ≠ γ s)
    (hne' : (γ s).v ≠ -x.v) : HasDerivAt (fun r => dist x (γ r)) ⟪gradDist x (γ s), u⟫ s := by
  have hs := sin_dist_pos hne hne'
  have e : (fun r => dist x (γ r)) = fun r => arccos ⟪x.v, (γ r).v⟫ := funext fun r => by
    rw [← cos_dist, arccos_cos dist_nonneg (dist_le_pi _ _)]
  have h1 : HasDerivAt (fun r => ⟪x.v, (γ r).v⟫) ⟪x.v, frame (γ s).v u⟫ s := by
    simpa using (hasDerivAt_const s x.v).inner ℝ h
  have hsq : 1 - ⟪x.v, (γ s).v⟫ ^ 2 = sin (dist x (γ s)) ^ 2 := by rw [← cos_dist, sin_sq]
  have n1 : ⟪x.v, (γ s).v⟫ ≠ -1 := fun h => hne' ((inner_eq_neg_one_iff _ _).1 h)
  have n2 : ⟪x.v, (γ s).v⟫ ≠ 1 := fun h => by
    rw [h] at hsq; nlinarith [pow_pos hs 2]
  rw [e]
  convert (hasDerivAt_arccos n1 n2).comp s h1 using 1
  · rfl
  rw [hsq, sqrt_sq hs.le, gradDist, if_neg n1, real_inner_smul_left, inner_comp, inner_neg_left,
    one_div]
  ring

end QOU.FluidDynamics.S3
