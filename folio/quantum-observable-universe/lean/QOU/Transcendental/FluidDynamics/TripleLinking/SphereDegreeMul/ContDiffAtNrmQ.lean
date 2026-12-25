import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.Defs

/-!
# The degree of maps into the 3-sphere is additive: `contDiffAt_nrmQ`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul`.

Archimedean step: T2 `contDiffAt_nrmQ`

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

lemma contDiffAt_nrmQ {q : ℍ[ℝ]} (h : q ≠ 0) : ContDiffAt ℝ 2 nrmQ q :=
  ((contDiffAt_norm ℝ h).inv (norm_ne_zero_iff.2 h)).smul contDiffAt_id

end QOU.TripleLinking
