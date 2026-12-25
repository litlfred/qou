import QOU.Transcendental.Observations.QCltEsseenSmoothing.IntegrableSqMulExp
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 8 of 28: `integral_sq_mul_exp`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_sq_mul_exp
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Gaussian

/-- `∫ t² e^{−t²/(2s)} dt = s·√(2πs)` (the Gaussian second moment). -/
theorem integral_sq_mul_exp {s : ℝ≥0} (hs : s ≠ 0) :
    ∫ t : ℝ, t ^ 2 * Real.exp (-t ^ 2 / (2 * s)) = s * √(2 * π * s) := by
  have hs0 : (0 : ℝ) < s := by positivity
  have h := variance_of_integral_eq_zero (X := id) (μ := gaussianReal 0 s)
    measurable_id.aemeasurable (by simp [integral_id_gaussianReal])
  rw [variance_id_gaussianReal, integral_gaussianReal_eq_integral_smul hs] at h
  simp only [id, gaussianPDFReal, sub_zero, smul_eq_mul] at h
  have e : (fun x : ℝ => (√(2 * π * s))⁻¹ * Real.exp (-x ^ 2 / (2 * s)) * x ^ 2)
      = fun x => (√(2 * π * s))⁻¹ * (x ^ 2 * Real.exp (-x ^ 2 / (2 * s))) := by
    funext x; ring
  rw [e, integral_const_mul] at h
  have hq : 0 < √(2 * π * s) := Real.sqrt_pos.2 (by positivity)
  rw [eq_inv_mul_iff_mul_eq₀ hq.ne'] at h
  linarith

end Gaussian

end QOU.Observations.QCltEsseenSmoothing
