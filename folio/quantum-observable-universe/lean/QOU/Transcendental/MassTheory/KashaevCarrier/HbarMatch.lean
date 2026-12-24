/-
# Matching `ħ = 2π/N` to `ħ = log q`

Archimedean step: T3 `hbar_match_iff`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md`. No measured value enters.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.MassTheory.KashaevCarrier.Defs

namespace QOU.Transcendental.MassTheory.KashaevCarrier

open Filter Topology Finset

/-- Matching `ħ = 2π/N` to `ħ = log q` forces `N = 2π / log q`; conversely that real `N`
works. Whether `2π/log q` is an integer is a fact about the chosen `q`, not about the family. -/
theorem hbar_match_iff {q : ℝ} (hq : 1 < q) {N : ℕ} (hN : 0 < N) :
    2 * Real.pi / N = Real.log q ↔ (N : ℝ) = 2 * Real.pi / Real.log q := by
  have hl : 0 < Real.log q := Real.log_pos hq
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  constructor
  · intro h
    rw [← h]; field_simp
  · intro h
    rw [h]; field_simp

end QOU.Transcendental.MassTheory.KashaevCarrier
