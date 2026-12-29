/-
  TAYLOR'S THEOREM TO SECOND ORDER, WITH THE INTEGRAL REMAINDER.

  Mathlib has `taylor_mean_remainder_lagrange`, stated through `ContDiffOn` and
  `iteratedDerivWithin`.  That is the right general form, and it is the wrong
  shape for a function whose derivatives one has as an explicit chain of
  `HasDerivAt`s — which is how every function in this corpus arrives
  (`hasDerivAt_Lob`, `hasDerivAt_log_two_sin`, `hasDerivAt_cos_div_sin`).
  Restating those as a `ContDiffOn` is more work than the theorem.

  So: the order-2 case, in the `HasDerivAt`-chain shape,

      f b = f a + f₁ a (b−a) + f₂ a (b−a)²/2 + ∫_a^b f₃ t (b−t)²/2 dt

  proved by ONE application of the fundamental theorem of calculus against

      F t = f t + f₁ t (b−t) + f₂ t (b−t)²/2,      F′ t = f₃ t (b−t)²/2

  where the two `f₁` terms and the two `f₂` terms cancel in pairs.  Same trick
  as `TrapezoidRule.lean`'s `F := w·f′ − w′·f`, and it works for the same
  reason: choosing the primitive so that the telescoping is visible turns a
  three-step induction into a single FTC.

  `b` is not required to be on either side of `a` — the bound carries `|b−a|³`
  and both orders are proved.

  -- Ref: [leitner2026] QOU/MathlibExt/TrapezoidRule.lean
-/
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# TaylorRemainder

Second-order Taylor formula with explicit integral remainder.

Archimedean step: T3 `integral_sq_weight`. The remaining 3 statement(s) of this file are one per module in the `TaylorRemainder/` chain; import `QOU.Transcendental.MathlibExt.TaylorRemainder.AbsTaylorTwoLe` for all of them.

-/
namespace MathlibExt

open Real MeasureTheory intervalIntegral

/-- `∫_a^b (b−t)²/2 dt = (b−a)³/6`, both orders. -/
theorem integral_sq_weight (a b : ℝ) :
    ∫ t in a..b, (b - t) ^ 2 / 2 = (b - a) ^ 3 / 6 := by
  have hG : ∀ t ∈ Set.uIcc a b,
      HasDerivAt (fun s : ℝ => -((b - s) ^ 3) / 6) ((b - t) ^ 2 / 2) t := by
    intro t _
    have hbt : HasDerivAt (fun s : ℝ => b - s) (-1) t := by
      simpa using (hasDerivAt_id t).const_sub b
    have h3 : HasDerivAt (fun s : ℝ => (b - s) ^ 3) (3 * (b - t) ^ 2 * (-1)) t := by
      simpa using hbt.fun_pow 3
    have := (h3.neg).div_const 6
    convert this using 1
    ring
  have hc : ContinuousOn (fun t : ℝ => (b - t) ^ 2 / 2) (Set.uIcc a b) := by fun_prop
  rw [integral_eq_sub_of_hasDerivAt hG (hc.intervalIntegrable ..)]
  ring


end MathlibExt
