import QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate.WeierstrassFactorOne
import QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Algebra.Ring.Regular

/-!
# `WeierstrassFactorEstimate`, step 3 of 9: `hasDerivAt_expSumR`

Split from `QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_expSumR
-/


namespace WeierstrassFactorEstimate

open scoped BigOperators
open intervalIntegral


theorem hasDerivAt_expSumR (p : ℕ) (t : ℝ) :
    HasDerivAt (expSumR p) (∑ k ∈ Finset.range p, t ^ k) t := by
  have h : ∀ k ∈ Finset.range p,
      HasDerivAt (fun x : ℝ => x ^ (k + 1) / ((k : ℝ) + 1)) (t ^ k) t := by
    intro k _
    have hk : ((k : ℝ) + 1) ≠ 0 := by positivity
    have hd := (hasDerivAt_pow (k + 1) t).div_const ((k : ℝ) + 1)
    convert hd using 1
    push_cast
    field_simp
  have hs := HasDerivAt.sum h
  have hfun : (∑ i ∈ Finset.range p, fun x : ℝ => x ^ (i + 1) / ((i : ℝ) + 1))
      = fun x : ℝ => ∑ k ∈ Finset.range p, x ^ (k + 1) / ((k : ℝ) + 1) := by
    funext x; simp
  rw [hfun] at hs
  exact hs


end WeierstrassFactorEstimate
