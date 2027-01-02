import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm.HasDerivAtCoord

/-!
# The angular form of `ℝ⁴`: `hasDerivAt_minor`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm`.

Archimedean step: T2 `hasDerivAt_minor`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.S3

lemma hasDerivAt_minor {f g : ℝ → E4} {f' g' : E4} {t : ℝ} (h : HasDerivAt f f' t) (k : HasDerivAt g g' t) (i j : Fin 4) :
    HasDerivAt (fun s => minor (f s) (g s) i j) (minor f' (g t) i j + minor (f t) g' i j) t := by
  refine (((hasDerivAt_coord h i).mul (hasDerivAt_coord k j)).sub ((hasDerivAt_coord h j).mul (hasDerivAt_coord k i))).congr_deriv ?_
  unfold minor; ring

end QOU.FluidDynamics.S3
