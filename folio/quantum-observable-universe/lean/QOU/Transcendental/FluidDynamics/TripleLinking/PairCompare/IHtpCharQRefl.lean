import QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare.Defs

/-!
# The composition law for two pairs of curves: `iHtp_charQ_refl`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare`.

Archimedean step: T2 `iHtp_charQ_refl`

-- Ref: [dgkmsv2009] §5; [milnor1954] J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma iHtp_charQ_refl {X Y c : ℝ → S3} (h : CurvePair X Y) (pc : PerCurve c) (oc : ∀ s, c s ∈ Off X Y) : IHtp (charQ X Y c) (charQ X Y c) :=
  IHtp.refl (qI.continuous.comp (continuous_charMap (h.curveX.cont.comp (continuous_apply 0)) (h.curveY.cont.comp (continuous_apply 1))
    (pc.cont.comp (continuous_apply 2)) (fun _ => h.disj _ _) (fun _ => (oc _).2 _) fun _ => ((oc _).1 _).symm))
    (fun x i => by simp only [charQ]; fin_cases i <;> simp [h.perX, h.perY, pc.per]) fun x => isUI_chB h (oc (x 2)) x

end QOU.TripleLinking
