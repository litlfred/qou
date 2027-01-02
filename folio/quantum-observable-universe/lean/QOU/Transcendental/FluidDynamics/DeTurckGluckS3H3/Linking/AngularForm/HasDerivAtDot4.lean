import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm.HasDerivAtCoord

/-!
# The angular form of `ℝ⁴`: `hasDerivAt_dot4`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm`.

Archimedean step: T2 `hasDerivAt_dot4`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.S3

lemma hasDerivAt_dot4 {f g : ℝ → E4} {f' g' : E4} {t : ℝ} (h : HasDerivAt f f' t) (k : HasDerivAt g g' t) :
    HasDerivAt (fun s => dot4 (f s) (g s)) (dot4 f' (g t) + dot4 (f t) g') t := by
  have e := fun i => (hasDerivAt_coord h i).mul (hasDerivAt_coord k i)
  refine ((((e 0).add (e 1)).add (e 2)).add (e 3)).congr_deriv ?_
  unfold dot4; ring

end QOU.FluidDynamics.S3
