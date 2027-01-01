import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `continuous_coord`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `continuous_coord`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma continuous_coord {U : H3 → T3} (hU : Continuous U) (i : Fin 3) : Continuous fun x => U x i :=
  (EuclideanSpace.proj (𝕜 := ℝ) i).continuous.comp hU

end QOU.FluidDynamics.H3
