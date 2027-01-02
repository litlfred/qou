import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.CDiffCompCurve
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.CDiffContinuous
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.CDiffContinuousD
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.CDiffHasFDerivAt
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.ContinuousRot
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.FrameRot

/-!
# Convolutions on the 3-sphere: `hasFlow`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv`.

Archimedean step: T2 `hasFlow`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {V : S3 → E}

/-- The derivative of `z ↦ V(y z)` along the flows. -/
lemma CDiff.hasFlow (h : CDiff 1 V) (y : S3) :
    HasFlow flow (fun z => V (y * z)) fun a z => D V (y * z) (rot z⁻¹ (bas a)) where
  cont := h.continuous.comp (continuous_const.mul continuous_id)
  cont' a := h.continuous_D.comp ((continuous_const.mul continuous_id).prodMk
    (continuous_rot.comp (continuous_inv.prodMk continuous_const)))
  deriv a z := by
    have hc : HasDerivAt (fun s => (y * (flow a s * z)).v) (frame (y * z).v (rot z⁻¹ (bas a))) 0 := by
      have h1 : HasDerivAt (fun s => qm y.v (flow a s * z).v) (qm y.v (qm !₂[0, bas a 0, bas a 1, bas a 2] z.v)) 0 :=
        ((leftL y).toContinuousLinearEquiv.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt (0 : ℝ) (hasDerivAt_flow a z))
      refine h1.congr_deriv ?_
      exact (frame_rot a y z).symm
    have := h.comp_curve (c := fun s => y * (flow a s * z)) (t := 0) (b := rot z⁻¹ (bas a)) (by simpa only [flow_zero] using hc)
    simpa only [flow_zero] using this

end QOU.FluidDynamics.S3
