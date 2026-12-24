import QOU.Transcendental.BraidKnotOctonion.Clausen.SumLogSinLeIntegralFallingIcc
import Mathlib.Analysis.SpecialFunctions.Integrability.LogMeromorphic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Integrals.LogTrigonometric
import Mathlib.Analysis.Complex.AbelLimit
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.SumIntegralComparisons
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Core.PolylogArgumentAlgebra

/-!
# `Clausen`, step 37 of 50: `integral_le_sum_log_sin_falling_Icc`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_le_sum_log_sin_falling_Icc
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Saddle brick E4e-ii, lower (sorry-free).** Falling-half Kashaev-indexed
    lower bound with explicit boundary terms: on `[mπ/N, kπ/N] ⊆ [π/2, π)`,
    `∫_{mπ/N}^{kπ/N} ≤ (π/N)·Σ_{j∈Icc (m+1) k} + (π/N)·f(mπ/N) − (π/N)·f(kπ/N)`
    — the E5 assembly bounds the two boundary terms (near `π/2` the integrand is
    at most `log 2`; near `π` it mirrors the E4d singular cell by
    `sin(π−u) = sin u`). (bean qou-x5mg) -/
theorem integral_le_sum_log_sin_falling_Icc {N m k : ℕ} (hN : 1 ≤ N) (hmk : m ≤ k)
    (hlo : π / 2 ≤ (m : ℝ) * (π / N)) (hhi : (k : ℝ) * (π / N) < π) :
    (∫ u in ((m : ℝ) * (π / N))..((k : ℝ) * (π / N)), Real.log (2 * Real.sin u))
      ≤ (π / N) * (∑ j ∈ Finset.Icc (m + 1) k,
            Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
        + (π / N) * Real.log (2 * Real.sin ((m : ℝ) * (π / N)))
        - (π / N) * Real.log (2 * Real.sin ((k : ℝ) * (π / N))) := by
  have h := integral_le_sum_log_sin_falling hN hmk hlo hhi
  have hdec := sum_Ico_eq_add_sum_Icc_sub
    (fun j : ℕ => Real.log (2 * Real.sin ((j : ℝ) * (π / N)))) hmk
  rw [hdec] at h
  calc (∫ u in ((m : ℝ) * (π / N))..((k : ℝ) * (π / N)), Real.log (2 * Real.sin u))
      ≤ (π / N) * (Real.log (2 * Real.sin ((m : ℝ) * (π / N)))
          + (∑ j ∈ Finset.Icc (m + 1) k, Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
          - Real.log (2 * Real.sin ((k : ℝ) * (π / N)))) := h
    _ = (π / N) * (∑ j ∈ Finset.Icc (m + 1) k,
            Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
        + (π / N) * Real.log (2 * Real.sin ((m : ℝ) * (π / N)))
        - (π / N) * Real.log (2 * Real.sin ((k : ℝ) * (π / N))) := by ring


end QOU.Knot
