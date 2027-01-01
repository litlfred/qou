import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BiotSavart
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SmoothIntegral

/-!
# Convolutions in hyperbolic space: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open scoped Pointwise

namespace QOU.FluidDynamics.H3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The half-space. -/
def half : Set T3 := {x | 0 < x 2}

/-- The product in coordinates. -/
noncomputable def mulP (p x : T3) : T3 := !₂[p 0 + p 2 * x 0, p 1 + p 2 * x 1, p 2 * x 2]

end QOU.FluidDynamics.H3

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open scoped Pointwise

namespace QOU.FluidDynamics.H3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {V : H3 → E}

/-- The flow of `exp(s eₐ)` in the frame at `x`. -/
noncomputable def fr (a : Fin 3) (x : H3) : T3 :=
  if a = 0 then !₂[ch x - hy x 2, 0, 0] else if a = 1 then !₂[0, ch x - hy x 2, 0] else !₂[hy x 0, hy x 1, 1]

/-- The convolution. -/
noncomputable def conv (K : H3 → E →L[ℝ] F) (V : H3 → E) (y : H3) : F := ∫ x, K x (V (y * x)) ∂vol

end QOU.FluidDynamics.H3
