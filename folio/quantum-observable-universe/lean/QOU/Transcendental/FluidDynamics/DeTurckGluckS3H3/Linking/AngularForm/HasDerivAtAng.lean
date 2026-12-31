import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm.Dot4SelfNe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm.HasDerivAtDot4
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm.HasDerivAtDet4

/-!
# The angular form of `ℝ⁴`: `hasDerivAt_ang`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm`.

Archimedean step: T2 `hasDerivAt_ang`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.S3

lemma hasDerivAt_ang {z u v w : ℝ → E4} {z' u' v' w' : E4} {t : ℝ} (hz : HasDerivAt z z' t) (hu : HasDerivAt u u' t)
    (hv : HasDerivAt v v' t) (hw : HasDerivAt w w' t) (h0 : z t ≠ 0) :
    HasDerivAt (fun s => ang (z s) (u s) (v s) (w s)) (dang (z t) (u t) (v t) (w t) z' u' v' w') t := by
  have h1 := dot4_self_ne h0
  refine ((hasDerivAt_det4 hz hu hv hw).div ((hasDerivAt_dot4 hz hz).pow 2) (pow_ne_zero 2 h1)).congr_deriv ?_
  have e : dot4 z' (z t) = dot4 (z t) z' := by unfold dot4; ring
  rw [dang, e]
  simp only [Pi.pow_apply]
  field_simp
  ring

end QOU.FluidDynamics.S3
