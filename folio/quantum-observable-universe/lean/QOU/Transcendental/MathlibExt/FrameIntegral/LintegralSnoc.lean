import QOU.Transcendental.MathlibExt.FrameIntegral.DensitySnoc

/-!
# Integrals over frames in Gram–Schmidt coordinates, step 18 of 19: `lintegral_snoc`

The overview is in `QOU.Transcendental.MathlibExt.FrameIntegral`.

Archimedean step: T3 `FrameIntegral.lintegral_snoc`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

/-- Tonelli's theorem for the last coordinate. -/
theorem lintegral_snoc {X : Type*} [MeasurableSpace X] (μ : Measure X) [SigmaFinite μ] (k : ℕ)
    {f : (Fin (k + 1) → X) → ℝ≥0∞} (hf : Measurable f) :
    ∫⁻ v, f v ∂(Measure.pi fun _ => μ) =
      ∫⁻ w : Fin k → X, ∫⁻ x, f (Fin.snoc w x) ∂μ ∂(Measure.pi fun _ => μ) := by
  let e := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (k + 1) => X) (Fin.last k)
  have h := (measurePreserving_piFinSuccAbove (fun _ : Fin (k + 1) => μ) (Fin.last k)).symm e
  rw [← h.lintegral_comp hf]
  refine (lintegral_prod_symm _ (hf.comp h.measurable).aemeasurable).trans ?_
  refine lintegral_congr fun w => lintegral_congr fun x => congrArg f ?_
  exact Fin.insertNth_last' x w

end MathlibExt.FrameIntegral
