import QOU.Transcendental.BraidKnotOctonion.LobNearZero.ContinuousOnLogSinc
import QOU.Transcendental.BraidKnotOctonion.LobNearZero

/-!
# `LobNearZero`, step 6 of 7: `integral_logSinc_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.LobNearZero` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_logSinc_eq
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **`∫_a^b logSinc = (Λ(a) − Λ(b)) − (b log 2b − b − (a log 2a − a))`**
for `0 < a ≤ b < π`.  This is the FTC step with the singular part removed. -/
theorem integral_logSinc_eq {a b : ℝ} (ha : 0 < a) (hb : b < π) (hab : a ≤ b) :
    (∫ t in a..b, logSinc t)
      = (Lob a - Lob b) - (b * Real.log (2 * b) - b - (a * Real.log (2 * a) - a)) := by
  have hSint : IntervalIntegrable logSinc MeasureTheory.volume a b := by
    apply ContinuousOn.intervalIntegrable
    rw [Set.uIcc_of_le hab]
    exact continuousOn_logSinc ha hb
  have hLint : IntervalIntegrable (fun t => Real.log (2 * t)) MeasureTheory.volume a b := by
    apply ContinuousOn.intervalIntegrable
    intro x hx
    rw [Set.uIcc_of_le hab, Set.mem_Icc] at hx
    have hx0 : (0 : ℝ) < 2 * x := by nlinarith [lt_of_lt_of_le ha hx.1]
    exact ((Real.continuousAt_log (ne_of_gt hx0)).comp
      (continuous_const.mul continuous_id).continuousAt).continuousWithinAt
  have hsplit : (∫ t in a..b, Real.log (2 * Real.sin t))
      = (∫ t in a..b, logSinc t) + ∫ t in a..b, Real.log (2 * t) := by
    rw [← intervalIntegral.integral_add hSint hLint]
    refine intervalIntegral.integral_congr (fun t ht => ?_)
    rw [Set.uIcc_of_le hab, Set.mem_Icc] at ht
    exact log_two_sin_eq_logSinc_add (lt_of_lt_of_le ha ht.1) (lt_of_le_of_lt ht.2 hb)
  have hLob := integral_log_two_sin ha hb hab
  rw [hLob, integral_log_two_mul ha hab] at hsplit
  linarith

end QOU.Knot.FigureEightVolume
