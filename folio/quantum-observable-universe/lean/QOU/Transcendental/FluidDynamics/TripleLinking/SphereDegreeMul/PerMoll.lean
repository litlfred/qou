import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.Defs

/-!
# The degree of maps into the 3-sphere is additive: `per_moll`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul`.

Archimedean step: T2 `per_moll`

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

lemma per_moll {f : E3 → F} (hf : IsPer f) (n : ℕ) : IsPer (moll f n) := by
  intro x i
  simp only [moll, convolution_def]
  congr 1; ext t
  rw [show x + Pi.single i 1 - t = x - t + Pi.single i 1 by abel, hf]

end QOU.TripleLinking
