import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.LoopLiftEnds

/-!
# The composition law for Pontryagin's invariant: `hasDegs_chB`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw`.

Archimedean step: T2 `hasDegs_chB`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The degrees at the constant loop. -/
lemma hasDegs_chB {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} (hb : b ∈ Off X Y) {r : ℤ} (hr : IsLink X Y r) :
    HasDegs (chB X Y b) ![0, 0, r] := by
  have hc : BaseLoop X Y b fun _ => b := ⟨⟨continuous_const, fun _ => rfl⟩, fun _ => hb, rfl⟩
  obtain ⟨p, q, hp, -⟩ := exists_hasDegs_charQ h hr hc.per hc.off
  have t : LoopLift X Y b (fun _ => b) 0 1 := ⟨fun _ => rfl, fun x => by show (1 : ℍ[ℝ]) = _; simp [expMap, linAng, circ],
    fun _ _ x => by show (1 : ℍ[ℝ]) * _ = _ * (1 : ℍ[ℝ]); rw [one_mul, mul_one], rfl⟩
  have e := t.ends hD h hc hp
  have e0 := congrFun e 0
  have e1 := congrFun e 1
  simp at e0 e1
  subst e0 e1
  exact hp

end QOU.TripleLinking
