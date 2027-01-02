import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.ClosedCurveFlat
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.FlatEqFrame

/-!
# The stereographic images of closed curves in the 3-sphere: `stereo_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula`.

Archimedean step: T3 `stereo_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

lemma stereo_eq (p x : S3) : stereo p x = coordL p.v (flat p.v x.v) := by
  have hp : ‖-p.v‖ = 1 := by rw [norm_neg, p.norm_v]
  change _ = WithLp.ofLp (comp (-p.v) (flat p.v x.v))
  rw [flat_eq_frame, comp_frame hp]

end QOU.FluidDynamics.S3
