import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.Defs

/-!
# The degree of maps of the 3-torus into the 3-sphere: `continuous_volPull`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree`.

Archimedean step: T2 `continuous_volPull`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma continuous_volPull {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 1 f) : Continuous (volPull f) := by
  have h : ∀ i, Continuous (logL f i) := fun i =>
    hf.continuous.star.mul ((hf.continuous_fderiv one_ne_zero).clm_apply continuous_const)
  exact (Quaternion.continuous_re.comp (((h 0).mul (h 1)).mul (h 2))).neg

end QOU.TripleLinking
