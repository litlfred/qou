import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.BaseLoopMem
import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.ChBFlat
import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.LoopLiftConjLoopEq

/-!
# The composition law for Pontryagin's invariant: `ends`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw`.

Archimedean step: T2 `ends`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The end of a lift is given by the degrees. -/
lemma LoopLift.ends {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} {c : ℝ → S3} (hc : BaseLoop X Y b c)
    {a p : Fin 3 → ℤ} {W : pathGroup (chB X Y b)} (hW : LoopLift X Y b c a W) (hp : HasDegs (charQ X Y c) p) : a = ![-p 1, p 0, 0] := by
  rw [← hW.conjLoop_eq hc.per] at hp
  obtain ⟨h1, h2⟩ := end_class hD (f := chB X Y b) (continuous_chB h continuous_const continuous_id fun _ => hc.mem) (isPer_chB h b)
    (isUI_chB h hc.mem) (chB_flat X Y b) hW.flat hW.start hW.stop hp
  ext i; fin_cases i
  · simp [h2]
  · simp [h1]
  · exact hW.flat

end QOU.TripleLinking
