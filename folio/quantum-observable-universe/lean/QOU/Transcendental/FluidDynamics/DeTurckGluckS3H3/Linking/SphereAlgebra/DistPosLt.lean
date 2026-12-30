import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.Defs

/-!
# The integrands of the linking integrals on the 3-sphere in coordinates of `ℝ⁴`: `dist_pos_lt`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra`.

Archimedean step: T3 `dist_pos_lt`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

section Generic

variable {x y : S3} (h : x ≠ y) (h' : y.v ≠ -x.v)

include h h'

lemma dist_pos_lt : 0 < dist x y ∧ dist x y < π := by
  refine ⟨dist_pos.2 h, lt_of_le_of_ne (dist_le_pi x y) fun h1 => h' ?_⟩
  rw [← inner_eq_neg_one_iff, ← cos_dist, h1, cos_pi]

end Generic

end QOU.FluidDynamics.S3
