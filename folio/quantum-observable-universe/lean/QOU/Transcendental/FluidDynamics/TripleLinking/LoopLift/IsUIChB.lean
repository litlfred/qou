import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift.Defs

/-!
# Lifts of families of loops in the complement of two curves: `isUI_chB`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift`.

Archimedean step: T2 `isUI_chB`

-- Ref: [dgkmsv2009] §3 and §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma isUI_chB {X Y : ℝ → S3} (h : CurvePair X Y) {z : S3} (o : z ∈ Off X Y) (x : E3) : IsUI (chB X Y z x) :=
  ⟨isIm_quatI _, by rw [chB, norm_qI]; exact nrm_unitV (confF_ne (h.disj _ _).symm (o.1 _).symm (o.2 _))⟩

end QOU.TripleLinking
