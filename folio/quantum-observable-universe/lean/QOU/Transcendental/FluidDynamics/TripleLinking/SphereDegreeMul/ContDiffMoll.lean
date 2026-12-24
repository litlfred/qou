import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.Defs

/-!
# The degree of maps into the 3-sphere is additive: `contDiff_moll`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul`.

Archimedean step: T2 `contDiff_moll`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion Convolution

namespace QOU.TripleLinking

variable {F : Type*} [NormedAddCommGroup F]

variable [NormedSpace ℝ F]

lemma contDiff_moll {f : E3 → F} (hf : Continuous f) (n : ℕ) : ContDiff ℝ 2 (moll f n) :=
  (bmp n).hasCompactSupport_normed.contDiff_convolution_left _ (n := 2) (bmp n).contDiff_normed hf.locallyIntegrable

end QOU.TripleLinking
