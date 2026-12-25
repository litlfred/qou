import QOU.Transcendental.Bridges.Periods.QuantumDilog.HasSumDTermK
import QOU.Core.QDifferenceHypertranscendence
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `QuantumDilog`, step 4 of 6: `hasSum_dTerm_j`

Split from `QOU.Transcendental.Bridges.Periods.QuantumDilog` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasSum_dTerm_j
-/


namespace QOU.Transcendental.Bridges.Periods.QuantumDilog

open QOU.Core.QDifferenceHypertranscendence QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation Filter Finset Polynomial


/-- Summed over `j`: the geometric series gives `w^{k+1}/((k+1)(1 − p^{k+1}))`. -/
theorem hasSum_dTerm_j {p w : ℝ} (h0 : 0 ≤ p) (h1 : p < 1) (k : ℕ) :
    HasSum (fun j => dTerm p w (j, k))
      (w ^ (k + 1) / (((k : ℝ) + 1) * (1 - p ^ (k + 1)))) := by
  have hr0 : 0 ≤ p ^ (k + 1) := pow_nonneg h0 _
  have hr1 : p ^ (k + 1) < 1 := pow_lt_one₀ h0 h1 (Nat.succ_ne_zero k)
  have hg := (hasSum_geometric_of_lt_one hr0 hr1).mul_right (w ^ (k + 1) / ((k : ℝ) + 1))
  have hne : (1 : ℝ) - p ^ (k + 1) ≠ 0 := by linarith
  have hk : ((k : ℝ) + 1) ≠ 0 := by positivity
  convert hg using 1
  · funext j
    simp only [dTerm]
    rw [mul_pow, ← pow_mul, mul_comm j (k + 1), pow_mul]
    ring
  · field_simp


end QOU.Transcendental.Bridges.Periods.QuantumDilog
