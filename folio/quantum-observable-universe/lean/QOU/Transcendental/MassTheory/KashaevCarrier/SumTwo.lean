/-
# Exact value at `N = 2`

Archimedean step: T3 `kashaevSum_two`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md`. No measured value enters.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.MassTheory.KashaevCarrier.Defs

namespace QOU.Transcendental.MassTheory.KashaevCarrier

open Filter Topology Finset

/-- The exact value at `N = 2`: `1 + |1-(-1)|² = 5`. -/
theorem kashaevSum_two : kashaevSum 2 = 5 := by
  have h : Real.cos (2 * Real.pi * (1 : ℕ) / (2 : ℕ)) = -1 := by
    rw [show 2 * Real.pi * ((1 : ℕ) : ℝ) / ((2 : ℕ) : ℝ) = Real.pi by push_cast; ring]
    exact Real.cos_pi
  simp [kashaevSum, kashaevTerm, kashaevFactor, Finset.sum_range_succ] at *
  norm_num [h]

end QOU.Transcendental.MassTheory.KashaevCarrier
