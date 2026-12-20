import QOU.Transcendental.Nuclear.SpectatorEnergyMap.LogCellPosIff
import QOU.Transcendental.Nuclear.SpectatorEnergyMap

/-!
# `SpectatorEnergyMap`, step 4 of 10: `log_cell_bounds`

Split from `QOU.Transcendental.Nuclear.SpectatorEnergyMap` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 log_cell_bounds
-/

set_option autoImplicit false


namespace QOU.QBeta.SpectatorEnergyMap

open Real


/-! ## The base `E₀`, in units of `m_e` -/


/-- **Bounds on the log cell with `|c| = E₀`:** for every `q > 1`,
`2/q² < 2·(E₀/m_e)·log q < 2/q`. So the cell tends to `2·m_e` as `q → 1` and stays below it. -/
theorem log_cell_bounds (q : ℝ) (hq : 1 < q) :
    2 / q ^ 2 < 2 * e0 q * Real.log q ∧ 2 * e0 q * Real.log q < 2 / q := by
  have hq0 : 0 < q := by linarith
  have hq1 : 0 < q - 1 := by linarith
  have hup : Real.log q < q - 1 := by
    have := Real.log_lt_sub_one_of_pos hq0 (ne_of_gt hq)
    linarith
  have hlo : 1 - q⁻¹ < Real.log q := by
    have h := Real.log_lt_sub_one_of_pos (inv_pos.mpr hq0) (by
      intro h; have : q = 1 := by
        have := congrArg (·⁻¹) h; simpa using this
      linarith)
    rw [Real.log_inv] at h
    linarith
  have he : 2 * e0 q * Real.log q = 2 * Real.log q / (q * (q - 1)) := by
    unfold e0; ring
  have hden : 0 < q * (q - 1) := by positivity
  rw [he]
  constructor
  · rw [lt_div_iff₀ hden]
    have : 1 - q⁻¹ = (q - 1) / q := by field_simp
    rw [this] at hlo
    have h2 : 2 / q ^ 2 * (q * (q - 1)) = 2 * ((q - 1) / q) := by field_simp
    rw [h2]
    linarith
  · rw [div_lt_iff₀ hden]
    have h2 : 2 / q * (q * (q - 1)) = 2 * (q - 1) := by field_simp
    rw [h2]
    linarith


end QOU.QBeta.SpectatorEnergyMap
