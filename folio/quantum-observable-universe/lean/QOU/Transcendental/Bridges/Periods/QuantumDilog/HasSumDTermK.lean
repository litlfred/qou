import QOU.Transcendental.Bridges.Periods.QuantumDilog.SummableDTerm
import QOU.Core.QDifferenceHypertranscendence
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `QuantumDilog`, step 3 of 6: `hasSum_dTerm_k`

Split from `QOU.Transcendental.Bridges.Periods.QuantumDilog` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasSum_dTerm_k
-/


namespace QOU.Transcendental.Bridges.Periods.QuantumDilog

open QOU.Core.QDifferenceHypertranscendence QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation Filter Finset Polynomial


/-- Summed over `k`: the Mercator series gives `−log(1 − p^j w)`. -/
theorem hasSum_dTerm_k {p w : ℝ} (h0 : 0 ≤ p) (h1 : p < 1) (hw : |w| < 1) (j : ℕ) :
    HasSum (fun k => dTerm p w (j, k)) (-Real.log (1 - p ^ j * w)) := by
  have hx : |p ^ j * w| < 1 := by
    rw [abs_mul, abs_pow, abs_of_nonneg h0]
    calc p ^ j * |w| ≤ 1 * |w| := by gcongr; exact pow_le_one₀ h0 h1.le
      _ < 1 := by rw [one_mul]; exact hw
  simpa [dTerm] using Real.hasSum_pow_div_log_of_abs_lt_one hx


end QOU.Transcendental.Bridges.Periods.QuantumDilog
