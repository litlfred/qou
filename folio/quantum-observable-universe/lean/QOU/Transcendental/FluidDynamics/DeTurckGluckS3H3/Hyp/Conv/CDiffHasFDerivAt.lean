import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.IsOpenHalf
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.PosPrimeMem

/-!
# Convolutions in hyperbolic space: `hasFDerivAt`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv`.

Archimedean step: T2 `hasFDerivAt`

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

lemma CDiff.hasFDerivAt (h : CDiff 1 V) (x : H3) :
    HasFDerivAt (fun x => V (ofPos x)) (fderiv ℝ (fun x => V (ofPos x)) (pos' x)) (pos' x) :=
  ((h.differentiableOn one_ne_zero).differentiableAt (isOpen_half.mem_nhds (pos'_mem x))).hasFDerivAt

end QOU.FluidDynamics.H3
