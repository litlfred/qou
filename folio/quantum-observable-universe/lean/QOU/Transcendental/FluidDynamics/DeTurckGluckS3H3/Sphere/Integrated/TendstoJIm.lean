import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.NeOppNhds
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators

/-!
# The integrated identities on the 3-sphere: `tendsto_J_im`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated`.

Archimedean step: T3 `tendsto_J_im`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma tendsto_J_im : Tendsto (fun z => kJ (re z) * ‖im z‖) (𝓝[≠] 1) (𝓝 π) := by
  have h : Tendsto (fun z : S3 => π - dist z 1) (𝓝[≠] 1) (𝓝 π) := by
    have : Continuous fun z : S3 => π - dist z 1 := by fun_prop
    have := this.tendsto 1
    rw [dist_self, sub_zero] at this
    exact this.mono_left nhdsWithin_le_nhds
  refine h.congr' (ne_opp_nhds.mono fun z hz => ?_)
  have a0 := dist_pos.2 hz.1
  have a1 := dist_lt_pi hz.2
  beta_reduce
  rw [re_eq_cos, norm_im, kJ_cos a0 a1, mul_assoc, inv_mul_cancel₀ (sin_pos_of_pos_of_lt_pi a0 a1).ne', mul_one]

end QOU.FluidDynamics.S3
