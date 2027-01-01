import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.ContinuousPosPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.OfPosPosPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.PosPrimeMem

/-!
# Convolutions in hyperbolic space: `continuous`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv`.

Archimedean step: T2 `continuous`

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

lemma CDiff.continuous {n : ℕ∞} (h : CDiff n V) : Continuous V := by
  have := h.continuousOn.comp_continuous continuous_pos' pos'_mem
  simpa only [Function.comp_def, ofPos_pos'] using this

end QOU.FluidDynamics.H3
