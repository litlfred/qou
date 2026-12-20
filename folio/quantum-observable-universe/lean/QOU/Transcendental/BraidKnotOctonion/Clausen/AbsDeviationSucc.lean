import QOU.Transcendental.BraidKnotOctonion.Clausen.AbsFallingDeviationLe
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
# `Clausen`, step 45 of 50: `abs_deviation_succ`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_deviation_succ
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Saddle brick E5c-4a — one-cell extension step (sorry-free).** If the
    scaled Kashaev log-sum deviates from the Clausen primitive by at most `B`
    at index `k`, it deviates by at most `B + 2c` at `k + 1`, where
    `c = (π/N)(|f(π/N)| + log 2)`: the new summand is charged one `c` via
    E5c-2 and the new cell `[kπ/N, (k+1)π/N]` one `c` via the crude cell
    bound. Works anywhere in the mirror window (`k + 1 ≤ N − 1`) — this is
    the step that stitches the rising (E5c-1) and falling (E5c-3) halves
    across `π/2`. (bean qou-xqae) -/
theorem abs_deviation_succ {N k : ℕ} (hk : 1 ≤ k) (hk1N : k + 1 ≤ N - 1) {B : ℝ}
    (hB : |(π / N) * (∑ j ∈ Finset.Icc 1 k,
          Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
        - (-clausen (2 * ((k : ℝ) * (π / N))) / 2)| ≤ B) :
    |(π / N) * (∑ j ∈ Finset.Icc 1 (k + 1),
          Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
        - (-clausen (2 * (((k : ℝ) + 1) * (π / N))) / 2)|
      ≤ B + 2 * ((π / N) * (|Real.log (2 * Real.sin (π / N))| + Real.log 2)) := by
  have hpi := Real.pi_pos
  have hN3 : 3 ≤ N := by omega
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 1 ≤ N)
  have hh : (0 : ℝ) < π / N := by positivity
  have hfield : (N : ℝ) * (π / N) = π := by field_simp
  have hk' : (1 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk
  have hk2N' : (k : ℝ) + 2 ≤ (N : ℝ) := by exact_mod_cast (by omega : k + 2 ≤ N)
  have h3N : (3 : ℝ) ≤ (N : ℝ) := by exact_mod_cast hN3
  have hhπ : π / N ≤ π / 2 := by gcongr <;> linarith
  rw [Finset.sum_Icc_succ_top (by omega : 1 ≤ k + 1)]
  push_cast
  -- the new summand, bounded by E5c-2 on the mirror window
  have hterm : |Real.log (2 * Real.sin (((k : ℝ) + 1) * (π / N)))|
      ≤ |Real.log (2 * Real.sin (π / N))| + Real.log 2 := by
    refine abs_log_two_sin_le hh hhπ
      (by nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ (k : ℝ)) (le_of_lt hh)]) ?_
    nlinarith [mul_le_mul_of_nonneg_right hk2N' (le_of_lt hh), hfield]
  -- the new cell, bounded crudely
  have hcell : |(-clausen (2 * (((k : ℝ) + 1) * (π / N))) / 2)
        - (-clausen (2 * ((k : ℝ) * (π / N))) / 2)|
      ≤ (π / N) * (|Real.log (2 * Real.sin (π / N))| + Real.log 2) := by
    have hcb := abs_integral_log_sin_cell_le hh hhπ
      (a := (k : ℝ) * (π / N)) (b := ((k : ℝ) + 1) * (π / N))
      (by nlinarith)
      (by nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ (k : ℝ) - 1) (le_of_lt hh)])
      (by nlinarith [mul_le_mul_of_nonneg_right hk2N' (le_of_lt hh), hfield])
    rw [integral_log_sin_window] at hcb
    calc |(-clausen (2 * (((k : ℝ) + 1) * (π / N))) / 2)
          - (-clausen (2 * ((k : ℝ) * (π / N))) / 2)|
        ≤ (((k : ℝ) + 1) * (π / N) - (k : ℝ) * (π / N))
            * (|Real.log (2 * Real.sin (π / N))| + Real.log 2) := hcb
      _ = (π / N) * (|Real.log (2 * Real.sin (π / N))| + Real.log 2) := by ring
  rw [abs_le] at hB hterm hcell ⊢
  constructor
  · nlinarith [hB.1, hcell.2,
      mul_le_mul_of_nonneg_left hterm.1 (le_of_lt hh),
      mul_le_mul_of_nonneg_left hterm.2 (le_of_lt hh)]
  · nlinarith [hB.2, hcell.1,
      mul_le_mul_of_nonneg_left hterm.1 (le_of_lt hh),
      mul_le_mul_of_nonneg_left hterm.2 (le_of_lt hh)]


end QOU.Knot
