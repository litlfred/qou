import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.BaseLoopMem
import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.BaseLoopOne
import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.IsParamLiftLoopLift

/-!
# The composition law for Pontryagin's invariant: `exists_lift`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw`.

Archimedean step: T2 `exists_lift`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **Loops lift.** -/
lemma BaseLoop.exists_lift {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} {c : ℝ → S3} (hc : BaseLoop X Y b c) : ∃ a W, LoopLift X Y b c a W := by
  obtain ⟨a, K, hK⟩ := exists_param_lift h hc.mem (C := fun q => c q.2) (hc.per.cont.comp continuous_snd) (fun _ => hc.off _) (fun _ => hc.base)
    fun _ => hc.one
  exact ⟨a, _, hK.loopLift 0⟩

end QOU.TripleLinking
