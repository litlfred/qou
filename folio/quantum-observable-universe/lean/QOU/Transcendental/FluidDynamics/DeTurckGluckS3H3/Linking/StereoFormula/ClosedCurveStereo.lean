import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.ClosedCurveFlat
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.StereoEq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.HasDerivAtStereo

/-!
# The stereographic images of closed curves in the 3-sphere: `stereo`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula`.

Archimedean step: T3 `stereo`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

/-- The stereographic image of a closed curve in `ℝ³`. -/
lemma ClosedCurve.stereo {a : ℝ} {γ : ℝ → S3} (h : ClosedCurve a γ) {p : S3} (hp : ∀ s ∈ Icc 0 a, γ s ≠ p) :
    MathlibExt.GaussLinking.ClosedCurve a fun s => S3.stereo p (γ s) := by
  have h1 := h.flat hp
  obtain ⟨C, hC, B, hB⟩ := h1.ex
  refine ⟨h.nonneg, ?_, by rw [h.closed], C, hC, ‖coordL p.v‖ * B, fun t ht => ?_⟩
  · simp only [stereo_eq]
    exact (coordL p.v).continuous.comp_continuousOn h1.cont
  · obtain ⟨h2, h3⟩ := hB t ht
    have h4 := hasDerivAt_stereo h2.hasDerivAt
    exact ⟨h4.differentiableAt, h4.deriv ▸ (ContinuousLinearMap.le_opNorm _ _).trans (mul_le_mul_of_nonneg_left h3 (norm_nonneg _))⟩

end QOU.FluidDynamics.S3
