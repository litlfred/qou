import QOU.Transcendental.Observations.QCltEsseenSmoothing.IntegralSmoothSubLe
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 13 of 28: `norm_psi_le`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_psi_le
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Atomic
variable (Λ : Finset ℝ) (w : ℝ → ℝ) (σ : ℝ)
export QOU.Core.QCltEsseenSmoothingAlgebra (Fd Fd_mono Fd_nonneg Fd_le_one Fd_neg_le one_sub_Fd_le)

theorem norm_psi_le (t : ℝ) : ‖psi Λ w σ t‖ ≤ ∑ l ∈ Λ, |w l| := by
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun l _ => ?_)
  rw [norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_eq_abs]

end Atomic

end QOU.Observations.QCltEsseenSmoothing
