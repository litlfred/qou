import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.Defs

/-!
# Convolutions on the 3-sphere: `continuous_rot`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv`.

Archimedean step: T2 `continuous_rot`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {V : S3 → E}

lemma continuous_rot : Continuous fun p : S3 × T3 => rot p.1 p.2 := by
  have h1 : Continuous fun p : S3 × T3 => re p.1 := continuous_re.comp continuous_fst
  have h2 : Continuous fun p : S3 × T3 => im p.1 := continuous_im.comp continuous_fst
  have h3 : Continuous fun p : S3 × T3 => cross (im p.1) p.2 := continuous_cross.comp (h2.prodMk continuous_snd)
  unfold rot
  fun_prop

end QOU.FluidDynamics.S3
