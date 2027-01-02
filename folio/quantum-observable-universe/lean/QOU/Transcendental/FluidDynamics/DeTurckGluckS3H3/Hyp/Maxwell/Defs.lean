import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate

/-!
# Properties of the Biot–Savart integral in hyperbolic space: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

/-- `x ↦ V(y x)`. -/
noncomputable abbrev tr (V : H3 → T3) (y : H3) (x : H3) : T3 := V (y * x)

/-- Its derivatives along the flows. -/
noncomputable abbrev tr' (V : H3 → T3) (y : H3) (a : Fin 3) (x : H3) : T3 := D V (y * x) (fr a x)

end QOU.FluidDynamics.H3
