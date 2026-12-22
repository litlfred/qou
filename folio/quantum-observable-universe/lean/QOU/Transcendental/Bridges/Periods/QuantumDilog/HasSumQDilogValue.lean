import QOU.Transcendental.Bridges.Periods.QuantumDilog.HasSumDTermJ
import QOU.Core.QDifferenceHypertranscendence
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `QuantumDilog`, step 5 of 6: `hasSum_qDilog_value`

Split from `QOU.Transcendental.Bridges.Periods.QuantumDilog` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasSum_qDilog_value
-/


namespace QOU.Transcendental.Bridges.Periods.QuantumDilog

open QOU.Core.QDifferenceHypertranscendence QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation Filter Finset Polynomial


/-- The `Li_{2,p}` series in `ℝ` sums to the realised cut. -/
theorem hasSum_qDilog_value {p : ℚ} (h0 : 0 < p) (h1 : p < 1) (w : ℚ) (hw : |w| < 1) :
    HasSum (fun k : ℕ => (w : ℝ) ^ (k + 1) / (((k : ℝ) + 1) * (1 - (p : ℝ) ^ (k + 1))))
      (value (qDilogStep h0 h1 w hw)) := by
  have h0' : (0 : ℝ) ≤ p := by exact_mod_cast h0.le
  have h1' : (p : ℝ) < 1 := by exact_mod_cast h1
  have hw' : |(w : ℝ)| < 1 := by exact_mod_cast hw
  have hsum : Summable fun k : ℕ =>
      (w : ℝ) ^ (k + 1) / (((k : ℝ) + 1) * (1 - (p : ℝ) ^ (k + 1))) :=
    ((summable_dTerm h0' h1' hw').prod_symm.prod).congr fun k =>
      (hasSum_dTerm_j h0' h1' k).tsum_eq
  have hlim := hsum.hasSum.tendsto_sum_nat
  have h3 := tendsto_realise (qDilogStep h0 h1 w hw)
  have h4 : (fun n => ((qDilogStep h0 h1 w hw).realStage n : ℝ)) = fun n =>
      ∑ k ∈ range n, (w : ℝ) ^ (k + 1) / (((k : ℝ) + 1) * (1 - (p : ℝ) ^ (k + 1))) := by
    funext n
    show (((qDilogPoly p n).eval w : ℚ) : ℝ) = _
    rw [eval_qDilogPoly, qDilogStage]
    push_cast
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [qDilogCoeff]
    push_cast
    ring
  rw [h4] at h3
  rw [tendsto_nhds_unique h3 hlim]
  exact hsum.hasSum


end QOU.Transcendental.Bridges.Periods.QuantumDilog
