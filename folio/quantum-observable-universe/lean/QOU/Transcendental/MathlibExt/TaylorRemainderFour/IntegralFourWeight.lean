/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.TaylorRemainder
import QOU.Transcendental.MathlibExt.TaylorRemainder.AbsTaylorTwoLe

/-!
# `TaylorRemainderFour`, step 1: `integral_four_weight`

Split from `QOU.Transcendental.MathlibExt.TaylorRemainderFour` so that each module carries one archimedean step.

Archimedean step: T3 integral_four_weight
-/

namespace MathlibExt

open Real MeasureTheory intervalIntegral

/-- `∫_a^b (b−t)⁴/24 dt = (b−a)⁵/120`, both orders. -/
theorem integral_four_weight (a b : ℝ) :
    ∫ t in a..b, (b - t) ^ 4 / 24 = (b - a) ^ 5 / 120 := by
  have hG : ∀ t ∈ Set.uIcc a b,
      HasDerivAt (fun s : ℝ => -((b - s) ^ 5) / 120) ((b - t) ^ 4 / 24) t := by
    intro t _
    have hbt : HasDerivAt (fun s : ℝ => b - s) (-1) t := by
      simpa using (hasDerivAt_id t).const_sub b
    have h5 : HasDerivAt (fun s : ℝ => (b - s) ^ 5) (5 * (b - t) ^ 4 * (-1)) t := by
      simpa using hbt.pow 5
    have := (h5.neg).div_const 120
    convert this using 1
    ring
  have hc : ContinuousOn (fun t : ℝ => (b - t) ^ 4 / 24) (Set.uIcc a b) := by fun_prop
  rw [integral_eq_sub_of_hasDerivAt hG (hc.intervalIntegrable ..)]
  ring

end MathlibExt
