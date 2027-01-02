import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.Defs

/-!
# The stereographic images of closed curves in the 3-sphere: `frame_coordL`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula`.

Archimedean step: T3 `frame_coordL`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

/-- A derivative of a curve in the hyperplane orthogonal to `p` is in the hyperplane. -/
lemma frame_coordL {p : S3} {v : E4} (h : dot4 v p.v = 0) : frame (-p.v) (WithLp.toLp 2 (coordL p.v v)) = v := by
  have hp : ‖-p.v‖ = 1 := by rw [norm_neg, p.norm_v]
  change frame (-p.v) (comp (-p.v) v) = v
  rw [frame_comp hp, inner_neg_left, real_inner_comm, ← dot4_eq, h, neg_zero, zero_smul, sub_zero]

end QOU.FluidDynamics.S3
