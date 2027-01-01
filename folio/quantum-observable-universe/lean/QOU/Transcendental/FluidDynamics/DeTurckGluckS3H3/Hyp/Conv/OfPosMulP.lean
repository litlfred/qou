import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.OfPosPosPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.PosPrimeMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.PosPrimeOfPos

/-!
# Convolutions in hyperbolic space: `ofPos_mulP`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv`.

Archimedean step: T2 `ofPos_mulP`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open scoped Pointwise

namespace QOU.FluidDynamics.H3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

lemma ofPos_mulP {p x : T3} (hp : p ∈ half) (hx : x ∈ half) : ofPos (mulP p x) = ofPos p * ofPos x := by
  rw [← ofPos_pos' (ofPos p * ofPos x), pos'_mul, pos'_ofPos hp, pos'_ofPos hx]

end QOU.FluidDynamics.H3
