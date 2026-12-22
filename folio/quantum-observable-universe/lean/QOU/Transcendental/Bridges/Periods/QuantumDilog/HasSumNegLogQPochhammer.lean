import QOU.Transcendental.Bridges.Periods.QuantumDilog.HasSumQDilogValue
import QOU.Core.QDifferenceHypertranscendence
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `QuantumDilog`, step 6 of 6: `hasSum_neg_log_qPochhammer`

Split from `QOU.Transcendental.Bridges.Periods.QuantumDilog` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasSum_neg_log_qPochhammer
-/


namespace QOU.Transcendental.Bridges.Periods.QuantumDilog

open QOU.Core.QDifferenceHypertranscendence QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation Filter Finset Polynomial


/-- **Bridge.** For rational `0 < p < 1` and `|w| < 1`, `Σ_j −log(1 − p^j w)`, the logarithm
of `(w; p)_∞^{−1}`, is the real point of the located `Li_{2,p}` cut. -/
theorem hasSum_neg_log_qPochhammer {p : ℚ} (h0 : 0 < p) (h1 : p < 1) (w : ℚ) (hw : |w| < 1) :
    HasSum (fun j : ℕ => -Real.log (1 - (p : ℝ) ^ j * w)) (value (qDilogStep h0 h1 w hw)) := by
  have h0' : (0 : ℝ) ≤ p := by exact_mod_cast h0.le
  have h1' : (p : ℝ) < 1 := by exact_mod_cast h1
  have hw' : |(w : ℝ)| < 1 := by exact_mod_cast hw
  have hS := summable_dTerm h0' h1' hw'
  -- summing over `j` first gives the `Li_{2,p}` series, hence the cut value
  have hT : HasSum (dTerm (p : ℝ) w) (value (qDilogStep h0 h1 w hw)) := by
    have hk := hS.prod_symm.hasSum.prod_fiberwise fun k => hasSum_dTerm_j h0' h1' (w := w) k
    have hv := hasSum_qDilog_value h0 h1 w hw
    rw [hv.unique hk]
    exact (Equiv.prodComm ℕ ℕ).hasSum_iff.mp hS.prod_symm.hasSum
  -- summing over `k` first gives `Σ_j −log(1 − p^j w)`
  exact hT.prod_fiberwise fun j => hasSum_dTerm_k h0' h1' hw' j


end QOU.Transcendental.Bridges.Periods.QuantumDilog
