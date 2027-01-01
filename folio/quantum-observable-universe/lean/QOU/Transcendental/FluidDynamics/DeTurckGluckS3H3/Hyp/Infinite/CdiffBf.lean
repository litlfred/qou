import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.CdiffBu
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.CdiffKv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs

/-!
# A Biot–Savart field of infinite energy: `cdiff_bf`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `cdiff_bf`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

lemma cdiff_bf (n : ℕ∞) (i : Fin 3) : CDiff n (bf i) := ContDiffOn.smul (cdiff_bu n) (cdiff_kv n i)

end QOU.FluidDynamics.H3
