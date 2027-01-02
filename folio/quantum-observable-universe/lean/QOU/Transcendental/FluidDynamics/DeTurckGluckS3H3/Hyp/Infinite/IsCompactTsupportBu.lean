import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.BuSupport
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs

/-!
# A Biot–Savart field of infinite energy: `isCompact_tsupport_bu`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `isCompact_tsupport_bu`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

lemma isCompact_tsupport_bu : IsCompact (tsupport bu) :=
  HasCompactSupport.intro (isCompact_ch_le (1 + 1 / 4096)) fun x hx => by by_contra h; exact hx (bu_support h).le

end QOU.FluidDynamics.H3
