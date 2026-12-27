import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.CoshDistAxis
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.GradCosh
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.FrameVelHeight
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.FrameVelNormSq

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: `FrameVel.cosh_dist`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

Archimedean step: T3 `FrameVel.cosh_dist`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable {γ : ℝ → H3} {u : T3} {s : ℝ}

lemma FrameVel.cosh_dist (h : FrameVel γ u s) (x : H3) :
    HasDerivAt (fun r => cosh (dist x (γ r))) ⟪gradCosh x (γ s), u⟫ s := by
  have hx := x.pos
  have hy := (γ s).pos
  simp only [cosh_dist_axis]
  have h1 := ((h.normSq x).div (h.height.const_mul (2 * x.t)) (by positivity)).sub_const 1
  convert h1 using 1
  rw [gradCosh, real_inner_smul_left, inner_sub_left, real_inner_smul_left]
  field_simp

end QOU.FluidDynamics.H3
