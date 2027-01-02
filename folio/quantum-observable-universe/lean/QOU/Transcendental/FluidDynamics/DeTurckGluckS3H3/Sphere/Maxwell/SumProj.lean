import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral on the 3-sphere: `sum_proj`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell`.

Archimedean step: T3 `sum_proj`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {V : S3 → T3}

lemma sum_proj {f : S3 → T3} (hf : Integrable f vol) (i : Fin 3) : (∫ z, f z ∂vol) i = ∫ z, f z i ∂vol :=
  ((EuclideanSpace.proj (𝕜 := ℝ) i).integral_comp_comm hf).symm

end QOU.FluidDynamics.S3
