import QOU.Transcendental.MathlibExt.KhesinClosed.FlatFlux.IntegralGfield

/-!
# The flux of a curl against the flat angle is a line integral: `integrable_line`

One step towards `integral_flat_curl`; see `FlatFlux.lean`.

Archimedean step: T2 integrable_line
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {η : ℝ → R3}

/-- A continuous field along a closed curve is integrable. -/
lemma integrable_line (hη : ClosedCurve 1 η) {B : R3 → R3} (hB : Continuous B) :
    IntervalIntegrable (fun t => B (η t) ⬝ᵥ deriv η t) volume 0 1 := by
  obtain ⟨b, hb0, hb⟩ := hη.ae_deriv
  rw [intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one]
  obtain ⟨K, hK⟩ := isCompact_Icc.exists_bound_of_continuousOn
    (hB.comp_continuousOn hη.cont)
  haveI : IsFiniteMeasure (volume.restrict (Ioc (0 : ℝ) 1)) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact measure_Ioc_lt_top⟩
  refine Integrable.of_bound ?_ (‖dotL‖ * K * b) ?_
  · exact dotL.continuous₂.comp_aestronglyMeasurable
      ((hB.comp_aestronglyMeasurable hη.aesm).prodMk
        (stronglyMeasurable_deriv _).aestronglyMeasurable)
  · filter_upwards [hb, ae_restrict_mem measurableSet_Ioc] with t ht hti
    have h1 := hK t (Ioc_subset_Icc_self hti)
    refine ((dotL (B (η t))).le_opNorm (deriv η t)).trans
      (mul_le_mul ((dotL.le_opNorm _).trans ?_) ht (norm_nonneg _) ?_)
    · exact mul_le_mul_of_nonneg_left h1 (norm_nonneg _)
    · exact mul_nonneg (norm_nonneg dotL) ((norm_nonneg _).trans h1)

end

end MathlibExt.KhesinClosed
