import QOU.Transcendental.Observations.QCltEsseenSmoothing.PhiSubLe
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 6 of 28: `gaussianReal_tail`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gaussianReal_tail
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Gaussian

/-- **Chebyshev for a Gaussian.** `ℙ[|X − m| ≥ c] ≤ v/c²`. -/
theorem gaussianReal_tail (m : ℝ) (v : ℝ≥0) {c : ℝ} (hc : 0 < c) :
    (gaussianReal m v).real {x | c ≤ |x - m|} ≤ v / c ^ 2 := by
  have h := meas_ge_le_variance_div_sq (μ := gaussianReal m v) (X := id)
    (by exact_mod_cast memLp_id_gaussianReal (μ := m) (v := v) 2) hc
  simp only [id, integral_id_gaussianReal, variance_id_gaussianReal] at h
  rw [measureReal_def]
  exact ENNReal.toReal_le_of_le_ofReal (by positivity) h

end Gaussian

end QOU.Observations.QCltEsseenSmoothing
