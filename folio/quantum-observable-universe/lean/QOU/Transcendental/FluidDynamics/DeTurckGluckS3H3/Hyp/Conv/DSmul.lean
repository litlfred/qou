import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs

/-!
# Convolutions in hyperbolic space: `D_smul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv`.

Archimedean step: T2 `D_smul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open scoped Pointwise

namespace QOU.FluidDynamics.H3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {V : H3 → E}

lemma D_smul (V : H3 → E) (y : H3) (r : ℝ) (a : T3) : D V y (r • a) = r • D V y a := by
  simp only [D, map_smul]; rw [smul_comm]

end QOU.FluidDynamics.H3
