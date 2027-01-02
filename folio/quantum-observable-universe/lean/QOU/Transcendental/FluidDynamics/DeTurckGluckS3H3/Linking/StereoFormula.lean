import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.SubEqFlat
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.Dot4Flat
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.VelEqFlat
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.ClosedCurveClosed4
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.ClosedCurveStereo
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.FrameCoordL
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.Det4Frame

/-!
# The stereographic images of closed curves in the 3-sphere

The stereographic image from `p`, in the hyperplane orthogonal to `p` (`flat`) and in `ℝ³` (`stereo`), its derivative, and the orientation
(`det4_frame`). The image of a closed curve that does not pass through `p` is a closed curve.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/
