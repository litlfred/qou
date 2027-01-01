import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm.Defs

/-!
# The angular form of `ℝ⁴`: `hasDerivAt_coord`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm`.

Archimedean step: T2 `hasDerivAt_coord`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.S3

lemma hasDerivAt_coord {f : ℝ → E4} {f' : E4} {t : ℝ} (h : HasDerivAt f f' t) (i : Fin 4) : HasDerivAt (fun s => f s i) (f' i) t :=
  (EuclideanSpace.proj (𝕜 := ℝ) i).hasFDerivAt.comp_hasDerivAt t h

end QOU.FluidDynamics.S3
