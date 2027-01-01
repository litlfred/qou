import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.AesmOfContinuousOn
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.ContinuousDhyL
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.ContinuousOnKp
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.KqMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.KqPos
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.LocallyIntegrableOfBound

/-!
# Local integrability of the kernels in hyperbolic space: `locallyIntegrable_kerL`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable`.

Archimedean step: T3 `locallyIntegrable_kerL`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

theorem locallyIntegrable_kerL : LocallyIntegrable kerL vol := by
  refine locallyIntegrable_of_bound (g := fun x => ch x * (‖crossL‖ * ‖dhyL x‖)) (aesm_of_continuousOn
    (continuousOn_kp.smul ((crossL.continuous.comp continuous_hy).clm_comp continuous_dhyL).continuousOn))
    (continuous_ch.mul (continuous_const.mul continuous_dhyL.norm)) fun x hx => ?_
  have h1 := kq_mul hx
  have h2 := (kq_pos hx).le
  have h3 := (ch_pos x).le
  have h4 : ‖(crossL (hy x)).comp (dhyL x)‖ ≤ ‖crossL‖ * ‖hy x‖ * ‖dhyL x‖ :=
    (ContinuousLinearMap.opNorm_comp_le _ _).trans (mul_le_mul_of_nonneg_right (crossL.le_opNorm _) (norm_nonneg _))
  rw [kerL, norm_smul, kp, Real.norm_of_nonneg (mul_nonneg h3 h2)]
  calc _ ≤ ch x * kq (ch x) * (‖crossL‖ * ‖hy x‖ * ‖dhyL x‖) * ‖hy x‖ ^ 2 := by gcongr
    _ = ch x * (‖crossL‖ * ‖dhyL x‖) * (kq (ch x) * ‖hy x‖ ^ 3) := by ring
    _ = _ := by rw [h1, mul_one]

end QOU.FluidDynamics.H3
