import QOU.Transcendental.MathlibExt.KhesinClosed.FluxIntegral

/-!
# The integral of a potential along a curve: `integrableOn_dot`

One step towards `abs_lint_le`; see `LineIntegral.lean`.

Archimedean step: T1 integrableOn_dot
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

/-- A continuous field along a curve of bounded speed. -/
lemma integrableOn_dot {p η : ℝ → R3} (hp : ContinuousOn p (Icc 0 1)) {B : ℝ}
    (hB : ∀ᵐ t ∂volume.restrict (Icc (0 : ℝ) 1), ‖deriv η t‖ ≤ B) :
    IntegrableOn (fun t => p t ⬝ᵥ deriv η t) (Icc 0 1) := by
  obtain ⟨K, hK⟩ := isCompact_Icc.exists_bound_of_continuousOn hp
  haveI : IsFiniteMeasure (volume.restrict (Icc (0 : ℝ) 1)) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact measure_Icc_lt_top⟩
  refine Integrable.of_bound ?_ (‖dotL‖ * K * B) ?_
  · exact dotL.continuous₂.comp_aestronglyMeasurable
      ((hp.aestronglyMeasurable measurableSet_Icc).prodMk
        (stronglyMeasurable_deriv _).aestronglyMeasurable)
  · filter_upwards [hB, ae_restrict_mem measurableSet_Icc] with t h5 ht
    have h6 := hK t ht
    exact ((dotL (p t)).le_opNorm _).trans (mul_le_mul ((dotL.le_opNorm _).trans
      (mul_le_mul_of_nonneg_left h6 (norm_nonneg _))) h5 (norm_nonneg _)
        (mul_nonneg (norm_nonneg dotL) ((norm_nonneg _).trans h6)))

end

end MathlibExt.KhesinClosed
