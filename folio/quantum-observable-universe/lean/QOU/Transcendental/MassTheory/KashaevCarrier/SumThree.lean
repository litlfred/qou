/-
# Exact value at `N = 3`

Archimedean step: T3 `kashaevSum_three`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md`. No measured value enters.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.MassTheory.KashaevCarrier.Defs

namespace QOU.Transcendental.MassTheory.KashaevCarrier

open Filter Topology Finset

/-- The exact value at `N = 3`: `1 + 3 + 9 = 13`. -/
theorem kashaevSum_three : kashaevSum 3 = 13 := by
  have h1 : Real.cos (2 * Real.pi * ((1 : ℕ) : ℝ) / ((3 : ℕ) : ℝ)) = -1 / 2 := by
    rw [show 2 * Real.pi * ((1 : ℕ) : ℝ) / ((3 : ℕ) : ℝ) = Real.pi - Real.pi / 3 by
      push_cast; ring, Real.cos_pi_sub, Real.cos_pi_div_three]
    norm_num
  have h2 : Real.cos (2 * Real.pi * ((2 : ℕ) : ℝ) / ((3 : ℕ) : ℝ)) = -1 / 2 := by
    rw [show 2 * Real.pi * ((2 : ℕ) : ℝ) / ((3 : ℕ) : ℝ) = Real.pi / 3 + Real.pi by
      push_cast; ring, Real.cos_add_pi, Real.cos_pi_div_three]
    norm_num
  simp [kashaevSum, kashaevTerm, kashaevFactor, Finset.sum_range_succ,
    Finset.prod_Icc_succ_top] at *
  norm_num [h1, h2]

end QOU.Transcendental.MassTheory.KashaevCarrier
