import QOU.Transcendental.BraidKnotOctonion.Clausen.ClausenPi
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
# `Clausen`, step 7 of 50: `hasSum_pow_div_neg_log`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasSum_pow_div_neg_log
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Assembly brick 2a (sorry-free)** — the complex log power series at the
    boundary interior: `∑ₙ wⁿ/n = -log(1-w)` for `‖w‖ < 1`. Derived from Mathlib's
    `Complex.hasSum_taylorSeries_log` (`∑ (-1)^{n+1} zⁿ/n = log(1+z)`) at `z = -w`,
    with the sign algebra `(-1)^{n+1}(-w)ⁿ = -wⁿ`. (bean qou-6r0y) -/
theorem hasSum_pow_div_neg_log {w : ℂ} (hw : ‖w‖ < 1) :
    HasSum (fun n : ℕ => w ^ n / n) (-Complex.log (1 - w)) := by
  have h := Complex.hasSum_taylorSeries_log (z := -w) (by rwa [norm_neg])
  rw [show (1 : ℂ) + -w = 1 - w by ring] at h
  have hfun : (fun n : ℕ => w ^ n / (n : ℂ))
      = fun n : ℕ => -((-1 : ℂ) ^ (n + 1) * (-w) ^ n / n) := by
    funext n
    have e3 : ((-1 : ℂ) ^ n) * ((-1) ^ n) = 1 := by
      rw [← pow_add, ← two_mul, pow_mul]; norm_num
    rw [neg_pow w n, pow_succ,
      show ((-1 : ℂ) ^ n * (-1)) * ((-1) ^ n * w ^ n)
        = ((-1) ^ n * (-1) ^ n) * (-(w ^ n)) by ring, e3]
    ring
  rw [hfun]
  exact h.neg


end QOU.Knot
