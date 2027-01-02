import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs

/-!
# Convolutions in hyperbolic space: `isOpen_half`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv`.

Archimedean step: T2 `isOpen_half`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open scoped Pointwise

namespace QOU.FluidDynamics.H3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

lemma isOpen_half : IsOpen half := isOpen_lt continuous_const (EuclideanSpace.proj (𝕜 := ℝ) (2 : Fin 3)).continuous

end QOU.FluidDynamics.H3
