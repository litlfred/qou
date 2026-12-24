import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift.Defs

/-!
# Lifts of families of loops in the complement of two curves: `continuous_chB`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift`.

Archimedean step: T2 `continuous_chB`

-- Ref: [dgkmsv2009] §3 and §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma continuous_chB {X Y : ℝ → S3} (h : CurvePair X Y) {A : Type*} [TopologicalSpace A] {z : A → S3} {x : A → E3} (hz : Continuous z)
    (hx : Continuous x) (o : ∀ a, z a ∈ Off X Y) : Continuous fun a => chB X Y (z a) (x a) :=
  qI.continuous.comp (continuous_charMap (h.curveX.cont.comp ((continuous_apply 0).comp hx)) (h.curveY.cont.comp ((continuous_apply 1).comp hx)) hz
    (fun _ => h.disj _ _) (fun _ => (o _).2 _) fun _ => ((o _).1 _).symm)

end QOU.TripleLinking
