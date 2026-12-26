import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.Defs

/-!
# The composition law for Pontryagin's invariant: `stopU`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw`.

Archimedean step: T2 `stopU`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma LoopLift.stopU {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} (hb : b ∈ Off X Y) {c : ℝ → S3} {a : Fin 3 → ℤ} {W : pathGroup (chB X Y b)}
    (hW : LoopLift X Y b c a W) (x : E3) : W.1 (1, x) = expU (isUI_chB h hb) x (Multiplicative.ofAdd a) := Subtype.ext (hW.stop x)

end QOU.TripleLinking
