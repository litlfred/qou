import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative.DerivLob
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative

/-!
# `LobachevskyDerivative`, step 4 of 8: `hasDerivAt_neg_log_two_sin`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_neg_log_two_sin
-/

namespace QOU.Archimedean

open _root_.ClausenFunctionMathlibFiller

open _root_.BlochWignerLobachevsky

open Real

/-- **`(−log(2 sin ·))' = −cot`.**  The derivative of `Λ'`, stated on its own so
the second-derivative fact is available without unfolding `Λ`.

`d/dt −log(2 sin t) = −(2 cos t)/(2 sin t) = −cos t / sin t`. -/
theorem hasDerivAt_neg_log_two_sin {t : ℝ} (h0 : 0 < t) (hπ : t < π) :
    HasDerivAt (fun s : ℝ => -Real.log (2 * Real.sin s))
      (-(Real.cos t / Real.sin t)) t := by
  have hs : 0 < Real.sin t := Real.sin_pos_of_pos_of_lt_pi h0 hπ
  have hne : 2 * Real.sin t ≠ 0 := by positivity
  have hbase : HasDerivAt (fun s : ℝ => 2 * Real.sin s) (2 * Real.cos t) t := by
    simpa using (Real.hasDerivAt_sin t).const_mul (2 : ℝ)
  have hlog := (hbase.log hne).neg
  have hval : -(2 * Real.cos t / (2 * Real.sin t)) = -(Real.cos t / Real.sin t) := by
    field_simp
  rw [hval] at hlog
  exact hlog

end QOU.Archimedean
