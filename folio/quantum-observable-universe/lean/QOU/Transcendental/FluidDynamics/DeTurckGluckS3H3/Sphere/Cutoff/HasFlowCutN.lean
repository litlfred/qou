import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.ContinuousArg
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.ContinuousCutD
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.HasDerivAtSt

/-!
# Cutoff functions at the identity of the 3-sphere: `hasFlow_cut_n`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff`.

Archimedean step: T2 `hasFlow_cut_n`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma hasFlow_cut_n (n : ℕ) : HasFlow flow (cut n) fun a z => cutD n z * -im z a where
  cont := smoothTransition.continuous.comp (continuous_arg n)
  cont' a := (continuous_cutD n).mul ((EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp continuous_im).neg
  deriv a z := by
    have h := (((hasDerivAt_re a z).const_sub 1).const_mul ((n : ℝ) + 1)).sub_const 1
    have h2 : HasDerivAt smoothTransition (deriv smoothTransition (arg n z)) (((n : ℝ) + 1) * (1 - re (flow a 0 * z)) - 1) := by
      rw [flow_zero]; exact hasDerivAt_st _
    refine (HasDerivAt.comp (0 : ℝ) h2 h).congr_deriv ?_
    rw [cutD]; ring

end QOU.FluidDynamics.S3
