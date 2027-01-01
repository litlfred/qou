import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.ClosedCurveFlat
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.StereoEq

/-!
# The stereographic images of closed curves in the 3-sphere: `hasDerivAt_stereo`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula`.

Archimedean step: T3 `hasDerivAt_stereo`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

/-- The derivative of the stereographic image. -/
lemma hasDerivAt_stereo {p : S3} {γ : ℝ → S3} {t : ℝ} {v : E4} (h : HasDerivAt (fun s => flat p.v (γ s).v) v t) :
    HasDerivAt (fun s => stereo p (γ s)) (coordL p.v v) t := by
  simp only [stereo_eq]
  exact (coordL p.v).hasFDerivAt.comp_hasDerivAt t h

end QOU.FluidDynamics.S3
