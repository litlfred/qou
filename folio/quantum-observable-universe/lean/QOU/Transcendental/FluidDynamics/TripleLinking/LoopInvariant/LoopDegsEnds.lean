import QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant.Defs

/-!
# The integer `ζ` of a loop in the complement of two curves: `ends`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant`.

Archimedean step: T2 `ends`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma LoopDegs.ends {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} {c : ℝ → S3} (hc : BaseLoop X Y b c) {r p q : ℤ}
    (hp : LoopDegs X Y r c p q) {a : Fin 3 → ℤ} {W : pathGroup (chB X Y b)} (hW : LoopLift X Y b c a W) : a = ![-q, p, 0] := hW.ends hD h hc hp

end QOU.TripleLinking
