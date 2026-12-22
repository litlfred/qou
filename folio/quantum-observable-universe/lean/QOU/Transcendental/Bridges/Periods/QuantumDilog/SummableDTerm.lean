import QOU.Transcendental.Bridges.Periods.QuantumDilog
import QOU.Core.QDifferenceHypertranscendence
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `QuantumDilog`, step 2 of 6: `summable_dTerm`

Split from `QOU.Transcendental.Bridges.Periods.QuantumDilog` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 summable_dTerm
-/


namespace QOU.Transcendental.Bridges.Periods.QuantumDilog

open QOU.Core.QDifferenceHypertranscendence QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation Filter Finset Polynomial


/-- The double series is absolutely summable for `0 ≤ p < 1`, `|w| < 1`. -/
theorem summable_dTerm {p w : ℝ} (h0 : 0 ≤ p) (h1 : p < 1) (hw : |w| < 1) :
    Summable (dTerm p w) := by
  have hp : Summable fun j : ℕ => ‖p ^ j‖ := by
    simpa [Real.norm_eq_abs, abs_pow, abs_of_nonneg h0] using
      summable_geometric_of_lt_one h0 h1
  have hw' : Summable fun k : ℕ => ‖|w| ^ (k + 1)‖ := by
    have := (summable_geometric_of_lt_one (abs_nonneg w) hw).mul_left |w|
    simpa [Real.norm_eq_abs, abs_pow, abs_abs, pow_succ, mul_comm] using this
  have hprod := summable_mul_of_summable_norm hp hw'
  refine Summable.of_norm_bounded ?_ (norm_dTerm_le h0 h1.le)
  simpa [norm_mul, Real.norm_eq_abs, abs_pow, abs_of_nonneg h0, abs_abs] using hprod


end QOU.Transcendental.Bridges.Periods.QuantumDilog
