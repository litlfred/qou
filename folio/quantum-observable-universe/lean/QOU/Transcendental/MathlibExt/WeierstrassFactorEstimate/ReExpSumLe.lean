import QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate.IntegralPowMulExpExpSumR
import QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Algebra.Ring.Regular

/-!
# `WeierstrassFactorEstimate`, step 8 of 9: `re_expSum_le`

Split from `QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 re_expSum_le
-/


namespace WeierstrassFactorEstimate

open scoped BigOperators
open intervalIntegral


/-! ### Step 3 — the termwise real bound on the complex exponent -/

/-- `Re Sₚ(w) ≤ Sₚ(‖w‖)`: termwise, `Re(w^k) ≤ ‖w‖^k`. -/
theorem re_expSum_le (p : ℕ) (w : ℂ) : (expSum p w).re ≤ expSumR p ‖w‖ := by
  unfold expSum expSumR
  rw [Complex.re_sum]
  refine Finset.sum_le_sum fun k _ => ?_
  have hk : (0:ℝ) < (k : ℝ) + 1 := by positivity
  have hkc : ((k : ℂ) + 1) = ((((k : ℝ) + 1 : ℝ)) : ℂ) := by push_cast; ring
  rw [hkc, Complex.div_ofReal_re]
  have hre : (w ^ (k + 1)).re ≤ ‖w ^ (k + 1)‖ := Complex.re_le_norm _
  have hnorm : ‖w ^ (k + 1)‖ = ‖w‖ ^ (k + 1) := by rw [norm_pow]
  rw [hnorm] at hre
  gcongr


end WeierstrassFactorEstimate
