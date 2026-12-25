import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.IsOpenOff

/-!
# Additive functions of loops in the complement of a two-component link: `isOpen_off0`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology`.

Archimedean step: T2 `isOpen_off0`

-- Ref: J. W. Alexander, *A proof and extension of the Jordan–Brouwer separation theorem*, Trans. AMS 23 (1922); [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma isOpen_off0 {X Y : ℝ → S3} (h : CurvePair X Y) : IsOpen (Off0 X Y) := (isOpen_off h).preimage (continuous_unst _)

end QOU.TripleLinking
