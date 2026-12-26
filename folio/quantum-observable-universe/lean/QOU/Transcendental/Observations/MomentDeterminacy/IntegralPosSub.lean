import QOU.Transcendental.Observations.MomentDeterminacy.IntegrablePos

/-!
# MomentDeterminacy: `integral_pos_sub`

One archimedean statement of `QOU.Transcendental.Observations.MomentDeterminacy`.

Archimedean step: T3 integral_pos_sub
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.MomentDeterminacy

open MeasureTheory ProbabilityTheory Set Filter Topology Complex

variable {m : Measure ℝ} {g : ℝ → ℝ} {δ : ℝ}

theorem integral_pos_sub (hm : AEStronglyMeasurable g m) {φ : ℝ → ℂ} (hφ : Measurable φ)
    (h : Integrable (fun x => (g x : ℂ) * φ x) m) :
    ∫ x, φ x ∂(pos m g) - ∫ x, φ x ∂(pos m (-g)) = ∫ x, (g x : ℂ) * φ x ∂m := by
  have hb : ∀ s : ℝ → ℝ, AEStronglyMeasurable s m → (∀ x, |s x| = |g x|) →
      Integrable (fun x => (s x).toNNReal • φ x) m := by
    intro s hs hsg
    refine h.mono ?_ (Eventually.of_forall fun x => ?_)
    · exact ((Complex.measurable_ofReal.comp_aemeasurable
        hs.aemeasurable.real_toNNReal.coe_nnreal_real).mul hφ.aemeasurable).aestronglyMeasurable
    · rw [NNReal.smul_def, norm_smul, norm_mul, Complex.norm_real]
      refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
      rw [Real.norm_eq_abs, Real.norm_eq_abs, NNReal.abs_eq, Real.coe_toNNReal', ← hsg x]
      exact max_le (le_abs_self _) (abs_nonneg _)
  rw [pos, pos, integral_withDensity_eq_integral_smul₀ hm.aemeasurable.real_toNNReal,
    integral_withDensity_eq_integral_smul₀ hm.neg.aemeasurable.real_toNNReal,
    ← integral_sub (hb g hm fun _ => rfl) (hb (-g) hm.neg fun x => by simp)]
  refine integral_congr_ae (Eventually.of_forall fun x => ?_)
  simp only [NNReal.smul_def, Real.coe_toNNReal', Pi.neg_apply, Complex.real_smul, ← sub_mul,
    ← Complex.ofReal_sub, max_zero_sub_max_neg_zero_eq_self]

end QOU.Transcendental.Observations.MomentDeterminacy
