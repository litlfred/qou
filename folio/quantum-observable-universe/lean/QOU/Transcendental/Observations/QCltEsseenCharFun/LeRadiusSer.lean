import QOU.Transcendental.Observations.QCltEsseenCharFun.AbsCcMulLe
import QOU.Transcendental.Observations.QCltEsseenCharFun
import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Analysis.Analytic.OfScalars
import QOU.Transcendental.Observations.QCltBerryEsseenCited

/-!
# `QCltEsseenCharFun`, step 8 of 14: `le_radius_ser`

Split from `QOU.Transcendental.Observations.QCltEsseenCharFun` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 le_radius_ser
-/


namespace QOU.Observations.QCltEsseenCharFun

open MeasureTheory ProbabilityTheory Filter Topology
open QOU.Observations.QCltBerryEsseenCited
variable {μ : Measure ℝ}

section Bound

variable {N D A : ℝ}


theorem le_radius_ser (hD : 0 < D) (hA : 0 < A) (hcum : UniformCumulantBound μ N D A) :
    ENNReal.ofReal (rad D A) ≤ (ser μ).radius := by
  have hR := (rad_pos hD hA).le
  show (((rad D A).toNNReal : NNReal) : ENNReal) ≤ _
  refine (ser μ).le_radius_of_bound (|cc μ 0| + |cc μ 1| * rad D A + |N / (2 * D)|)
    fun n => ?_
  rw [ser, FormalMultilinearSeries.ofScalars_norm, Complex.norm_real, Real.norm_eq_abs,
    Real.coe_toNNReal _ hR]
  have h1 : 2 * Real.exp 1 * D * A * rad D A = 1 := by unfold rad; field_simp
  rcases n with _ | _ | n
  · simp only [pow_zero, mul_one]
    have := abs_nonneg (N / (2 * D)); have := abs_nonneg (cc μ 1); nlinarith
  · simp only [zero_add, pow_one]
    have := abs_nonneg (N / (2 * D)); have := abs_nonneg (cc μ 0); nlinarith
  · have := abs_cc_mul_le hD hA hcum (n := n + 2) (by omega) (rad D A) hR
    rw [h1, one_pow, mul_one] at this
    have : 0 ≤ |cc μ 0| + |cc μ 1| * rad D A := by positivity
    have := le_abs_self (N / (2 * D))
    linarith

end Bound


end QOU.Observations.QCltEsseenCharFun
