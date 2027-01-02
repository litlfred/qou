import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.CDiffHasFDerivAt
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.OfPosPosPrime

/-!
# Convolutions in hyperbolic space: `comp_curve`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv`.

Archimedean step: T2 `comp_curve`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open scoped Pointwise

namespace QOU.FluidDynamics.H3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {V : H3 → E}

/-- The chain rule along a curve. -/
lemma CDiff.comp_curve (h : CDiff 1 V) {c : ℝ → H3} {t : ℝ} {b : T3} (hc : HasDerivAt (fun s => pos' (c s)) ((c t).t • b) t) :
    HasDerivAt (fun s => V (c s)) (D V (c t) b) t := by
  have := (h.hasFDerivAt (c t)).comp_hasDerivAt t hc
  refine this.congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)
  simp only [Function.comp, ofPos_pos']

end QOU.FluidDynamics.H3
