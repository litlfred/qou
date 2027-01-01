import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.Defs

/-!
# The four properties do not determine the operator on `H³`: `isCompact_tsupport_inv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique`.

Archimedean step: T2 `isCompact_tsupport_inv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma isCompact_tsupport_inv {E : Type*} [NormedAddCommGroup E] {V : H3 → E} (hs : HasCompactSupport V) :
    IsCompact (tsupport fun x => V x⁻¹) := hs.comp_homeomorph (Homeomorph.inv H3)

end QOU.FluidDynamics.H3
