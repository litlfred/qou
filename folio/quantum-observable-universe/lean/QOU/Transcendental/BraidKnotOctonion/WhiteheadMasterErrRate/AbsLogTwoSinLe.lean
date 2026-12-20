import QOU.Transcendental.BraidKnotOctonion.WhiteheadMasterErrRate.ClausenLeSmall
import QOU.Transcendental.BraidKnotOctonion.WhiteheadMasterErrRate
import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay

/-!
# `WhiteheadMasterErrRate`, step 5 of 6: `abs_log_two_sin_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadMasterErrRate` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_log_two_sin_le
-/


namespace QOU.Knot.WhiteheadInner

open Real QOU.Knot.FigureEightVolume


theorem abs_log_two_sin_le {N : ℕ} (hN : 4 ≤ N) :
    |Real.log (2 * Real.sin (π / N))| ≤ Real.log N := by
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hN4 : (4 : ℝ) ≤ N := by exact_mod_cast hN
  have hle : π / N ≤ π / 2 := div_le_div_of_nonneg_left hpi.le (by norm_num) (by linarith)
  have hj := jordan (t := π / N) (by positivity) hle
  have hj' : 2 / π * (π / N) = 2 / N := by field_simp
  rw [hj'] at hj
  have hs1 := Real.sin_le_one (π / N)
  have hpos : 0 < 2 * Real.sin (π / N) := by
    have : 0 < (2 : ℝ) / N := by positivity
    linarith
  have hlog2 : Real.log 2 ≤ Real.log N := Real.log_le_log (by norm_num) (by linarith)
  have hup : Real.log (2 * Real.sin (π / N)) ≤ Real.log N :=
    le_trans (Real.log_le_log hpos (by linarith)) hlog2
  have hlo : -Real.log N ≤ Real.log (2 * Real.sin (π / N)) := by
    have h4 : (4 : ℝ) / N ≤ 2 * Real.sin (π / N) := by
      have : (4 : ℝ) / N = 2 * (2 / N) := by ring
      linarith
    have := Real.log_le_log (by positivity) h4
    rw [Real.log_div (by norm_num) hNpos.ne'] at this
    have : 0 ≤ Real.log 4 := Real.log_nonneg (by norm_num)
    linarith
  rw [abs_le]; exact ⟨hlo, hup⟩


end QOU.Knot.WhiteheadInner
