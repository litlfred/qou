import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.ClosedCurveFlat

/-!
# The stereographic images of closed curves in the 3-sphere: `flat_eq_frame`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula`.

Archimedean step: T3 `flat_eq_frame`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

/-- Left translation takes `ℝ³` to the hyperplane orthogonal to `p`. -/
lemma flat_eq_frame (p x : S3) : flat p.v x.v = frame (-p.v) (WithLp.toLp 2 (stereo p x)) := by
  have hp : ‖-p.v‖ = 1 := by rw [norm_neg, p.norm_v]
  have e : WithLp.toLp 2 (stereo p x) = (1 - dot4 p.v x.v)⁻¹ • comp (-p.v) x.v := by
    ext i
    change stereo p x i = _
    simp only [stereo, dot4_eq, PiLp.smul_apply, smul_eq_mul, div_eq_inv_mul]
  rw [e, map_smul, frame_comp hp, flat, inner_neg_left, neg_smul, smul_neg, neg_neg, dot4_eq]

end QOU.FluidDynamics.S3
