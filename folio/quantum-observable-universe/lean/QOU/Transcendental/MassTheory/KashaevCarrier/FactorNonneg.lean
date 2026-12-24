/-
# Each factor `2 - 2cos` is nonnegative

Archimedean step: T3 `kashaevFactor_nonneg`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md`. No measured value enters.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.MassTheory.KashaevCarrier.Defs

namespace QOU.Transcendental.MassTheory.KashaevCarrier

open Filter Topology Finset

theorem kashaevFactor_nonneg (N j : ℕ) : 0 ≤ kashaevFactor N j := by
  unfold kashaevFactor
  have := Real.cos_le_one (2 * Real.pi * j / N)
  linarith

end QOU.Transcendental.MassTheory.KashaevCarrier
