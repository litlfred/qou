import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Main

/-!
# The four properties do not determine the operator on `H³`: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- The linear functional `λ`. -/
noncomputable def lam (V : H3 → T3) : ℝ := ∫ x, V x⁻¹ 2 ∂vol

/-- A smooth field of compact support without divergence. -/
noncomputable def turnField (p : H3) : T3 := bu p • !₂[-hy p 1, hy p 0, 0]

end QOU.FluidDynamics.H3
