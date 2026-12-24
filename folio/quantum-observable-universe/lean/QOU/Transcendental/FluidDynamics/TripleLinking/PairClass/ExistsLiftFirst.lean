import QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant
import QOU.Transcendental.FluidDynamics.TripleLinking.PairClass.IsLinkConst

/-!
# Two pairs of curves with the same linking number: `exists_lift_first`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PairClass`.

Archimedean step: T2 `exists_lift_first`

-- Ref: H. Hopf, *Die Klassen der Abbildungen der n-dimensionalen Polyeder auf die n-dimensionale Sphäre*; [dgkmsv2009] §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The curve `X` as a loop in the complement of `Y` and a point `b`: a lift over the 2-torus. -/
lemma exists_lift_first {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} (hb : b ∈ Off X Y) {r : ℤ} (hr : IsLink X Y r) :
    ∃ W : pathGroup (chB Y (fun _ => b) (X 0)), LoopLift Y (fun _ => b) (X 0) X ![-r, 0, 0] W := by
  obtain ⟨D, hD⟩ := exists_isDegree
  have hp : CurvePair Y fun _ => b := ⟨h.smoothY, contDiff_const, h.perY, fun _ => rfl, fun s _ => hb.2 s⟩
  have bl : BaseLoop Y (fun _ => b) (X 0) X := ⟨h.curveX, fun s => ⟨fun t => (h.disj s t).symm, fun _ => (hb.1 s).symm⟩, rfl⟩
  have cX := closedCurve_of_smooth h.smoothX h.perX
  have cY := closedCurve_of_smooth h.smoothY h.perY
  have cb := closedCurve_of_smooth hp.smoothY hp.perY
  obtain ⟨p, q, hd, hl⟩ := exists_hasDegs_charQ hp (isLink_const Y b) bl.per bl.off
  obtain ⟨l1, l2⟩ := hl X cX fun _ _ => rfl
  obtain rfl := l1.unique cX cb (isLink_const X b)
  obtain rfl := l2.unique cX cY hr
  obtain ⟨a, W, hW⟩ := bl.exists_lift hp
  have := hW.ends hD hp bl hd
  exact ⟨W, by simpa using this ▸ hW⟩

end QOU.TripleLinking
