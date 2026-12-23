import QOU.Transcendental.Observations.MomentDeterminacy.IntegrablePow

/-!
# MomentDeterminacy: `integrable_pos`

One archimedean statement of `QOU.Transcendental.Observations.MomentDeterminacy`.

Archimedean step: T3 integrable_pos
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.MomentDeterminacy

open MeasureTheory ProbabilityTheory Set Filter Topology Complex

variable {m : Measure ℝ} {g : ℝ → ℝ} {δ : ℝ}

theorem integrable_pos (hm : AEStronglyMeasurable g m) {φ : ℝ → ℝ} (hφ : Measurable φ)
    (h : Integrable (fun x => φ x * g x) m) : MeasureTheory.Integrable φ (pos m g) := by
  rw [pos, integrable_withDensity_iff_integrable_smul₀ hm.aemeasurable.real_toNNReal]
  refine h.mono ?_ (Eventually.of_forall fun x => ?_)
  · exact (hm.aemeasurable.real_toNNReal.coe_nnreal_real.mul
      hφ.aemeasurable).aestronglyMeasurable
  · rw [NNReal.smul_def, smul_eq_mul, norm_mul, norm_mul, mul_comm]
    refine mul_le_mul_of_nonneg_left ?_ (norm_nonneg _)
    rw [Real.norm_eq_abs, Real.norm_eq_abs, NNReal.abs_eq, Real.coe_toNNReal']
    exact max_le (le_abs_self _) (abs_nonneg _)

end QOU.Transcendental.Observations.MomentDeterminacy
