import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.IsCompactTsupportBu

/-!
# A Biot–Savart field of infinite energy: `hasCompactSupport_bf`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `hasCompactSupport_bf`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

lemma hasCompactSupport_bf (i : Fin 3) : HasCompactSupport (bf i) :=
  HasCompactSupport.smul_right (f := bu) isCompact_tsupport_bu

end QOU.FluidDynamics.H3
