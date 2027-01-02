import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm.HasDerivAtAng
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm.DangClosed

/-!
# The angular form of `ℝ⁴`

`det4 z u v w / |z|⁴` is the pull-back of the volume form of the unit sphere to `ℝ⁴` without the origin. It is closed: for a map `Z` of
four parameters the alternating sum of the four derivatives is `0` (`dang_closed`).

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/
