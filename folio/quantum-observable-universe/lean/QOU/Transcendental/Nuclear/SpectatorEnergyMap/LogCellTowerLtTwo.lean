import QOU.Transcendental.Nuclear.SpectatorEnergyMap.LogCellBounds
import QOU.Transcendental.Nuclear.SpectatorEnergyMap

/-!
# `SpectatorEnergyMap`, step 5 of 10: `log_cell_tower_lt_two`

Split from `QOU.Transcendental.Nuclear.SpectatorEnergyMap` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 log_cell_tower_lt_two
-/

set_option autoImplicit false


namespace QOU.QBeta.SpectatorEnergyMap

open Real


/-- **With the tower-summed `E₀` the log cell stays below `2·m_e` for every `q > 1`.**
`2·(E₀^full/m_e)·log q < 2q/(2q−1) ≤ 2`. -/
theorem log_cell_tower_lt_two (q : ℝ) (hq : 1 < q) : 2 * e0Tower q * Real.log q < 2 := by
  have hb := (log_cell_bounds q hq).2
  have hq0 : 0 < q := by linarith
  have h21 : 0 < 2 * q - 1 := by linarith
  have hr : 0 < q ^ 2 / (2 * q - 1) := by positivity
  rw [tower_ratio q hq]
  have e : 2 * (e0 q * (q ^ 2 / (2 * q - 1))) * Real.log q
      = (2 * e0 q * Real.log q) * (q ^ 2 / (2 * q - 1)) := by ring
  rw [e]
  calc (2 * e0 q * Real.log q) * (q ^ 2 / (2 * q - 1))
      < 2 / q * (q ^ 2 / (2 * q - 1)) := mul_lt_mul_of_pos_right hb hr
    _ = 2 * q / (2 * q - 1) := by field_simp
    _ ≤ 2 := by rw [div_le_iff₀ h21]; linarith


end QOU.QBeta.SpectatorEnergyMap
