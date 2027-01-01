import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.CdiffT
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs

/-!
# A Biot–Savart field of infinite energy: `cdiff_tinv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `cdiff_tinv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

lemma cdiff_tinv (n : ℕ∞) : CDiff n fun p => p.t⁻¹ := ContDiffOn.inv (cdiff_t n) fun x _ => (ofPos x).pos.ne'

end QOU.FluidDynamics.H3
