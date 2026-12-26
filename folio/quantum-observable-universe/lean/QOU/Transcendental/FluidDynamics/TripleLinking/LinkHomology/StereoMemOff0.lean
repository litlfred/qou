import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.KnotPairSymm

/-!
# Additive functions of loops in the complement of a two-component link: `stereo_mem_off0`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology`.

Archimedean step: T2 `stereo_mem_off0`

-- Ref: J. W. Alexander, *A proof and extension of the Jordan–Brouwer separation theorem*, Trans. AMS 23 (1922); [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma stereo_mem_off0 {X Y : ℝ → S3} (z : Off X Y) : stereo (X 0) z ∈ Off0 X Y := by
  show unst (X 0) (stereo (X 0) z) ∈ Off X Y
  rw [unst_stereo (z.2.1 0).symm]; exact z.2

end QOU.TripleLinking
