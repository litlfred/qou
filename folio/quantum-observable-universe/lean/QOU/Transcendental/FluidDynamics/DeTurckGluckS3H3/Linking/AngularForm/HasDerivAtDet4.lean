import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm.HasDerivAtMinor

/-!
# The angular form of `ℝ⁴`: `hasDerivAt_det4`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm`.

Archimedean step: T2 `hasDerivAt_det4`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.S3

lemma hasDerivAt_det4 {z u v w : ℝ → E4} {z' u' v' w' : E4} {t : ℝ} (hz : HasDerivAt z z' t) (hu : HasDerivAt u u' t)
    (hv : HasDerivAt v v' t) (hw : HasDerivAt w w' t) :
    HasDerivAt (fun s => det4 (z s) (u s) (v s) (w s))
      (det4 z' (u t) (v t) (w t) + det4 (z t) u' (v t) (w t) + det4 (z t) (u t) v' (w t) + det4 (z t) (u t) (v t) w') t := by
  have m := fun i j => hasDerivAt_minor hz hu i j
  have n := fun i j => hasDerivAt_minor hv hw i j
  have e := (((((((m 0 1).mul (n 2 3)).sub ((m 0 2).mul (n 1 3))).add ((m 0 3).mul (n 1 2))).add ((m 1 2).mul (n 0 3))).sub
    ((m 1 3).mul (n 0 2))).add ((m 2 3).mul (n 0 1)))
  refine HasDerivAt.congr_deriv (f := fun s => det4 (z s) (u s) (v s) (w s)) e ?_
  unfold det4 minor; ring

end QOU.FluidDynamics.S3
