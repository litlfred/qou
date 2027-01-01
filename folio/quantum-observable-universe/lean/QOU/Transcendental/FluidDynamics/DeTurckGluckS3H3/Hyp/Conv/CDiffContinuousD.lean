import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.ContinuousPosPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.IsOpenHalf
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.PosPrimeMem

/-!
# Convolutions in hyperbolic space: `continuous_D`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv`.

Archimedean step: T2 `continuous_D`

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

lemma CDiff.continuous_D (h : CDiff 1 V) : Continuous fun p : H3 × T3 => D V p.1 p.2 := by
  have h1 : ContinuousOn (fderiv ℝ fun x => V (ofPos x)) half := h.continuousOn_fderiv_of_isOpen isOpen_half le_rfl
  have h2 : Continuous fun p : H3 × T3 => fderiv ℝ (fun x => V (ofPos x)) (pos' p.1) :=
    h1.comp_continuous (continuous_pos'.comp continuous_fst) fun p => pos'_mem p.1
  exact h2.clm_apply ((continuous_t.comp continuous_fst).smul continuous_snd)

end QOU.FluidDynamics.H3
