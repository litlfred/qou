import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.Defs

/-!
# The composition law for Pontryagin's invariant: `loopLift`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw`.

Archimedean step: T2 `loopLift`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma IsParamLift.loopLift {X Y : ℝ → S3} {b : S3} {C : ℝ × ℝ → S3} {a : Fin 3 → ℤ} {K : ℝ × (ℝ × E3) → UQ} (h : IsParamLift X Y b C a K) (τ : ℝ) :
    LoopLift X Y b (fun t => C (τ, t)) a (h.at τ) := ⟨h.start τ, h.stop τ, h.lift τ, h.flat⟩

end QOU.TripleLinking
