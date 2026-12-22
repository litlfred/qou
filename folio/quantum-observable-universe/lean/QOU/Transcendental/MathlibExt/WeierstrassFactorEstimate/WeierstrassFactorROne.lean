import QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate.WeierstrassFactorRZero
import QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Algebra.Ring.Regular

/-!
# `WeierstrassFactorEstimate`, step 6 of 9: `weierstrassFactorR_one`

Split from `QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 weierstrassFactorR_one
-/


namespace WeierstrassFactorEstimate

open scoped BigOperators
open intervalIntegral


/-- **`Eₚ(1) = 0` on ℝ.**  This single value is what makes the main constant
    exactly `1`: the total mass of the integral below is `1 - Eₚ(1) = 1`. -/
@[simp] theorem weierstrassFactorR_one (p : ℕ) : weierstrassFactorR p 1 = 0 := by
  simp [weierstrassFactorR]


end WeierstrassFactorEstimate
