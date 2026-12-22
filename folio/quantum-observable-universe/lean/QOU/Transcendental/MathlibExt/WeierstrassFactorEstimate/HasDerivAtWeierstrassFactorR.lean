import QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate.HasDerivAtExpSumR
import QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Algebra.Ring.Regular

/-!
# `WeierstrassFactorEstimate`, step 4 of 9: `hasDerivAt_weierstrassFactorR`

Split from `QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_weierstrassFactorR
-/


namespace WeierstrassFactorEstimate

open scoped BigOperators
open intervalIntegral


/-- Real analogue of the derivative identity. -/
theorem hasDerivAt_weierstrassFactorR (p : ℕ) (t : ℝ) :
    HasDerivAt (weierstrassFactorR p) (-t ^ p * Real.exp (expSumR p t)) t := by
  unfold weierstrassFactorR
  have hlin : HasDerivAt (fun x : ℝ => 1 - x) (-1) t := by
    simpa using (hasDerivAt_id t).const_sub 1
  have hexp : HasDerivAt (fun x : ℝ => Real.exp (expSumR p x))
      (Real.exp (expSumR p t) * ∑ k ∈ Finset.range p, t ^ k) t := by
    have := (hasDerivAt_expSumR p t).exp
    simpa [mul_comm] using this
  have h := hlin.mul hexp
  have htel : (1 - t) * (∑ k ∈ Finset.range p, t ^ k) = 1 - t ^ p := by
    have hg := geom_sum_mul t p
    linear_combination -hg
  convert h using 1
  linear_combination (-(Real.exp (expSumR p t))) * htel


end WeierstrassFactorEstimate
