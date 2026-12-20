import QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate.WeierstrassFactorROne
import QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Algebra.Ring.Regular

/-!
# `WeierstrassFactorEstimate`, step 7 of 9: `integral_pow_mul_exp_expSumR`

Split from `QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_pow_mul_exp_expSumR
-/


namespace WeierstrassFactorEstimate

open scoped BigOperators
open intervalIntegral


/-- **The total mass is exactly `1`.**  `∫₀¹ t^p·exp(Sₚ(t)) dt = 1`.

    This is the sharp step.  Bounding the integrand crudely by `exp(H_p)`
    would give `e^{H_p}/(p+1) > 1` for `p ≥ 1` — too weak.  Here the integral
    is evaluated EXACTLY by the fundamental theorem of calculus applied to
    `1 - Eₚ`, whose endpoint values are `0` and `1 - Eₚ(1) = 1`. -/
theorem integral_pow_mul_exp_expSumR (p : ℕ) :
    ∫ t in (0:ℝ)..1, t ^ p * Real.exp (expSumR p t) = 1 := by
  have hderiv : ∀ t ∈ Set.uIcc (0:ℝ) 1,
      HasDerivAt (fun x => 1 - weierstrassFactorR p x)
        (t ^ p * Real.exp (expSumR p t)) t := by
    intro t _
    have := (hasDerivAt_weierstrassFactorR p t).const_sub 1
    simpa using this
  have hint : IntervalIntegrable (fun t : ℝ => t ^ p * Real.exp (expSumR p t))
      MeasureTheory.volume 0 1 := by
    apply Continuous.intervalIntegrable
    unfold expSumR
    fun_prop
  have := intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint
  simpa using this


end WeierstrassFactorEstimate
