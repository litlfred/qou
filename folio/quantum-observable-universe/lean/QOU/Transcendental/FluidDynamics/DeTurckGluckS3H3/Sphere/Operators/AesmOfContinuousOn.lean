import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.Defs

/-!
# The kernels as integrable functions with values in the operators, and the Biot–Savart integrals as convolutions: `aesm_of_continuousOn`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators`.

Archimedean step: T3 `aesm_of_continuousOn`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

lemma aesm_of_continuousOn {E : Type*} [NormedAddCommGroup E] [SecondCountableTopologyEither S3 E] {f : S3 → E}
    (h : ContinuousOn f {1}ᶜ) : AEStronglyMeasurable f vol := by
  have h1 := h.aestronglyMeasurable (μ := vol) (measurableSet_singleton (1 : S3)).compl
  have h2 : vol.restrict ({1}ᶜ : Set S3) = vol := Measure.restrict_eq_self_of_ae_mem ((ae_ne 1).mono fun _ h => h)
  rwa [h2] at h1

end S3

end QOU.FluidDynamics
