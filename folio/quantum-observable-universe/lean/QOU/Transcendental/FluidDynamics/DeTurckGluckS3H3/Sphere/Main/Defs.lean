import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: assembly: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {V : S3 → T3}

instance : vol.IsOpenPosMeasure := isOpenPosMeasure_of_mulLeftInvariant_of_compact univ isCompact_univ (by
  rw [vol_univ]; have := pi_pos; simp)

end S3

end QOU.FluidDynamics
