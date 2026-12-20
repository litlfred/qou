import QOU.Transcendental.BraidKnotOctonion.Clausen.TendstoCl2Reg
import Mathlib.Analysis.SpecialFunctions.Integrability.LogMeromorphic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Integrals.LogTrigonometric
import Mathlib.Analysis.Complex.AbelLimit
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.SumIntegralComparisons
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Core.PolylogArgumentAlgebra

/-!
# `Clausen`, step 6 of 50: `clausen_pi`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 clausen_pi
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **`clausen π = 0` (Route-B brick 2, sorry-free).** The interior agreement
    point that pins the bridge constant. Change of variables `t = 2x`
    (`integral_comp_div`) reduces to `∫₀^{π/2} log(2 sin x)`, which splits
    *pointwise* on `Ι 0 (π/2)` (there `sin x > 0`) into `log 2 + log sin x`;
    Mathlib's `integral_log_sin_zero_pi_div_two = -log2·π/2` then gives
    `(π/2)log2 + (-log2·π/2) = 0`. No a.e. reasoning. -/
theorem clausen_pi : clausen π = 0 := by
  have hpi := Real.pi_pos
  have hhalf : (∫ x in (0:ℝ)..(π / 2), Real.log (2 * Real.sin x)) = 0 := by
    have hia : IntervalIntegrable (fun x => Real.log (Real.sin x)) volume 0 (π / 2) :=
      intervalIntegrable_log_sin
    have hsplit : (∫ x in (0:ℝ)..(π / 2), Real.log (2 * Real.sin x))
        = ∫ x in (0:ℝ)..(π / 2), (Real.log 2 + Real.log (Real.sin x)) := by
      apply intervalIntegral.integral_congr_ae
      refine Filter.Eventually.of_forall (fun x hx => ?_)
      rw [Set.uIoc_of_le (by linarith [Real.pi_pos] : (0:ℝ) ≤ π / 2)] at hx
      have hsx : 0 < Real.sin x :=
        Real.sin_pos_of_pos_of_lt_pi hx.1 (by linarith [Real.pi_pos, hx.2])
      rw [Real.log_mul two_ne_zero (ne_of_gt hsx)]
    rw [hsplit, intervalIntegral.integral_add _root_.intervalIntegrable_const hia,
      integral_log_sin_zero_pi_div_two, intervalIntegral.integral_const, smul_eq_mul]
    ring
  have hcov : clausen π
      = -(2 * ∫ x in (0:ℝ)..(π / 2), Real.log (2 * Real.sin x)) := by
    unfold clausen
    rw [intervalIntegral.integral_neg]
    congr 1
    have h := intervalIntegral.integral_comp_div
      (f := fun u => Real.log (2 * Real.sin u)) (a := 0) (b := π) (c := 2) two_ne_zero
    simpa using h
  rw [hcov, hhalf]; ring


end QOU.Knot
