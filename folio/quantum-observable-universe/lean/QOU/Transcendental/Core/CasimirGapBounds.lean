import QOU.Transcendental.MathlibExt.CotThreeTermBounds

/-!
# The finite Casimir sum after three terms

`½(cot(π/4L) - 1) = 2L/π - ½ - π/(24L) - ρ` with
`π³/(5760 L³) ≤ ρ ≤ π³/(5760 L³) · 16L²/(16L² - 1)`: the `O(L⁻³)` with its constant, two-sided.

Archimedean step: T2 casimir_gap_bounds (through `Real.cot_three_term_bounds`).
-/

namespace QOU.Transcendental.Core.CasimirGapBounds

open Real

/-- The finite Casimir sum `½(cot(π/4L) - 1)`, for real `L ≥ 1`. -/
theorem casimir_gap_bounds {L : ℝ} (hL : 1 ≤ L) :
    π ^ 3 / (5760 * L ^ 3) ≤
        2 * L / π - 1 / 2 - π / (24 * L) - (Real.cot (π / (4 * L)) - 1) / 2 ∧
      2 * L / π - 1 / 2 - π / (24 * L) - (Real.cot (π / (4 * L)) - 1) / 2 ≤
        π ^ 3 / (5760 * L ^ 3) * (16 * L ^ 2 / (16 * L ^ 2 - 1)) := by
  have hL0 : 0 < L := by linarith
  have hp := Real.pi_pos
  have h1 : 1 / (4 * L) < 1 := by rw [div_lt_one (by positivity)]; linarith
  obtain ⟨a, b⟩ := cot_three_term_bounds (y := 1 / (4 * L)) (by positivity) h1
  have e0 : π * (1 / (4 * L)) = π / (4 * L) := by ring
  rw [e0] at a b
  set c := Real.cot (π / (4 * L))
  have hD : 16 * L ^ 2 - 1 ≠ 0 := by nlinarith
  have key : 2 * L / π - 1 / 2 - π / (24 * L) - (c - 1) / 2 =
      (1 / (1 / (4 * L)) - π ^ 2 / 3 * (1 / (4 * L)) - π * c) / (2 * π) := by
    field_simp; ring
  rw [key]
  constructor
  · rw [le_div_iff₀ (by positivity)]
    refine le_trans (le_of_eq ?_) a
    field_simp; ring
  · rw [div_le_iff₀ (by positivity)]
    refine b.trans (le_of_eq ?_)
    have h2 : 1 - (1 / (4 * L)) ^ 2 = (16 * L ^ 2 - 1) / (16 * L ^ 2) := by field_simp; ring
    rw [h2]
    field_simp; ring

end QOU.Transcendental.Core.CasimirGapBounds
