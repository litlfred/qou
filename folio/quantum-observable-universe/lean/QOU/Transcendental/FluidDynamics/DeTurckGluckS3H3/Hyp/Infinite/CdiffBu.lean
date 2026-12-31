import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.CdiffCh
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs

/-!
# A Biot–Savart field of infinite energy: `cdiff_bu`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `cdiff_bu`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

lemma cdiff_bu (n : ℕ∞) : CDiff n bu :=
  (smoothTransition.contDiff (n := n)).comp_contDiffOn (contDiffOn_const.sub (ContDiffOn.sub (cdiff_ch n) contDiffOn_const))

end QOU.FluidDynamics.H3
