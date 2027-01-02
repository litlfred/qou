import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.ContinuousFrame
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.ContinuousV
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.VNe

/-!
# Convolutions on the 3-sphere: `continuous_D`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv`.

Archimedean step: T2 `continuous_D`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {V : S3 → E}

lemma CDiff.continuous_D (h : CDiff 1 V) : Continuous fun p : S3 × T3 => D V p.1 p.2 := by
  have h1 : ContinuousOn (fderiv ℝ fun x => V (ray x)) {0}ᶜ := h.continuousOn_fderiv_of_isOpen isOpen_compl_singleton le_rfl
  have h2 : Continuous fun p : S3 × T3 => fderiv ℝ (fun x => V (ray x)) p.1.v :=
    h1.comp_continuous (continuous_v.comp continuous_fst) fun p => p.1.v_ne_zero
  exact h2.clm_apply (continuous_frame.comp ((continuous_v.comp continuous_fst).prodMk continuous_snd))

end QOU.FluidDynamics.S3
