import QOU.Transcendental.BraidKnotOctonion.LobNearZero.LogTwoSinEqLogSincAdd
import QOU.Transcendental.BraidKnotOctonion.LobNearZero

/-!
# `LobNearZero`, step 4 of 7: `integral_log_two_mul`

Split from `QOU.Transcendental.BraidKnotOctonion.LobNearZero` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_log_two_mul
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **`∫_a^b log(2t) dt = b·log(2b) − b − (a·log(2a) − a)`** for `0 < a ≤ b`. -/
theorem integral_log_two_mul {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) :
    (∫ t in a..b, Real.log (2 * t))
      = b * Real.log (2 * b) - b - (a * Real.log (2 * a) - a) := by
  have hb : 0 < b := lt_of_lt_of_le ha hab
  have hcong : (∫ t in a..b, Real.log (2 * t))
      = ∫ t in a..b, (Real.log 2 + Real.log t) := by
    refine intervalIntegral.integral_congr (fun t ht => ?_)
    rw [Set.uIcc_of_le hab, Set.mem_Icc] at ht
    exact Real.log_mul two_ne_zero (ne_of_gt (lt_of_lt_of_le ha ht.1))
  rw [hcong, intervalIntegral.integral_add
    (intervalIntegrable_const) (intervalIntegral.intervalIntegrable_log' ..),
    intervalIntegral.integral_const, integral_log,
    Real.log_mul two_ne_zero (ne_of_gt hb), Real.log_mul two_ne_zero (ne_of_gt ha),
    smul_eq_mul]
  ring

end QOU.Knot.FigureEightVolume
