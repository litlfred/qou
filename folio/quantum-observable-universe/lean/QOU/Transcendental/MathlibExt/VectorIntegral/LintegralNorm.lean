import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Normed.Lp.MeasurableSpace
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.MeasureTheory.Measure.Haar.Unique
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

/-!
# Integrals over a vector in coordinates along an orthonormal family, step 1 of 2: `lintegral_norm`

The overview is in `QOU.Transcendental.MathlibExt.VectorIntegral`.

Archimedean step: T3 `FrameIntegral.lintegral_norm`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Metric Module
open scoped ENNReal InnerProductSpace

/-- The integral of a function of the norm. -/
theorem lintegral_norm {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E]
    [MeasurableSpace E] [BorelSpace E] [FiniteDimensional ℝ E] (μ : Measure E)
    [μ.IsAddHaarMeasure] {G : ℝ → ℝ≥0∞} (hG : Measurable G) :
    ∫⁻ x, G ‖x‖ ∂μ = μ.toSphere univ *
      ∫⁻ s in Ioi (0 : ℝ), ENNReal.ofReal (s ^ (finrank ℝ E - 1)) * G s := by
  have h₁ : ∫⁻ x, G ‖x‖ ∂μ = ∫⁻ x : ({0}ᶜ : Set E), G ‖(x : E)‖ ∂(μ.comap (↑)) := by
    rw [lintegral_subtype_comap (measurableSet_singleton _).compl fun x => G ‖x‖,
      restrict_compl_singleton]
  have h₂ : Measurable fun s : Ioi (0 : ℝ) => G s := hG.comp measurable_subtype_coe
  have h₃ := (μ.measurePreserving_homeomorphUnitSphereProd).lintegral_comp
    (f := fun p => G p.2) (h₂.comp measurable_snd)
  rw [h₁]
  refine (Eq.trans ?_ h₃).trans ?_
  · congr 1; funext x; simp [homeomorphUnitSphereProd]
  refine (lintegral_prod _ (h₂.comp measurable_snd).aemeasurable).trans ?_
  change ∫⁻ _, ∫⁻ s, G s ∂(volumeIoiPow _) ∂_ = _
  rw [lintegral_const, mul_comm]
  refine congrArg _ ?_
  rw [volumeIoiPow, lintegral_withDensity_eq_lintegral_mul _ (by fun_prop) h₂]
  exact lintegral_subtype_comap measurableSet_Ioi
    fun s => ENNReal.ofReal (s ^ (finrank ℝ E - 1)) * G s

end MathlibExt.FrameIntegral
