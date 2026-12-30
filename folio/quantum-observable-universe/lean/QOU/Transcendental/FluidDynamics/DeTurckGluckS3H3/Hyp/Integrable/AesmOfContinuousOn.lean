import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.AeNe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.Defs

/-!
# Local integrability of the kernels in hyperbolic space: `aesm_of_continuousOn`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable`.

Archimedean step: T3 `aesm_of_continuousOn`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma aesm_of_continuousOn {E : Type*} [NormedAddCommGroup E] [SecondCountableTopologyEither H3 E] {f : H3 → E}
    (h : ContinuousOn f {1}ᶜ) : AEStronglyMeasurable f vol := by
  have h1 := h.aestronglyMeasurable (μ := vol) (measurableSet_singleton (1 : H3)).compl
  have h2 : vol.restrict ({1}ᶜ : Set H3) = vol := Measure.restrict_eq_self_of_ae_mem ((ae_ne 1).mono fun _ h => h)
  rwa [h2] at h1

end QOU.FluidDynamics.H3
