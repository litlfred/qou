import QOU.Transcendental.Nuclear.BarEvenForcesStationarity.ZCBarEven
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Tactic
import QOU.Core.BarEvenForcesStationarity

/-!
# `BarEvenForcesStationarity`, step 3 of 4: `deriv_zD_at_one`

Split from `QOU.Transcendental.Nuclear.BarEvenForcesStationarity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deriv_zD_at_one
-/


namespace QOU.QBeta.BarEven

open Filter Topology


/-- `z_D'(1) = 1 ≠ 0`, so nothing forces the `t²` match for convention D.
Stated as the explicit difference quotient limit's value via `deriv`. -/
theorem deriv_zD_at_one : deriv zD 1 = 1 := by
  have hd : HasDerivAt (fun q : ℝ => q ^ 3) 3 1 := by
    simpa using (hasDerivAt_pow 3 (1 : ℝ))
  have he : HasDerivAt (fun q : ℝ => q ^ 2 + 1) 2 1 := by
    simpa using (hasDerivAt_pow 2 (1 : ℝ)).add_const 1
  have hne : ((1 : ℝ) ^ 2 + 1) ≠ 0 := by norm_num
  have hdiv := hd.div he hne
  have h : HasDerivAt zD 1 1 := by
    unfold zD
    convert hdiv using 1
    norm_num
  exact h.deriv


end QOU.QBeta.BarEven
