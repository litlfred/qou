import QOU.Transcendental.HeckeTemperleyLieb.YoungChannelVertex
import QOU.Transcendental.HeckeTemperleyLieb.YoungChannelLogRatioPos
import QOU.Transcendental.HeckeTemperleyLieb.YoungChannelLogRatioLtCell
import QOU.Transcendental.HeckeTemperleyLieb.YoungChannelLogRatioLe
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# Young-Channel Combined Vertex Energy Sandwich (`0 < ΔE_vertex < 2 E₀ ln q`)

Split from `QOU.Transcendental.HeckeTemperleyLieb.YoungChannelVertex` (`qou-dk7p` / `qou-tnz0`).

Archimedean step: T3 vertex_lt_cell
-/

namespace QOU.QBeta.YoungChannelVertex

/-- Combined bound: for `E₀ > 0` and `q > 1`, the `du → ud` vertex energy is positive, strictly
below the cell `2 E₀ ln q`, and at most `E₀ (q - q⁻¹)² / 2`. -/
theorem vertex_lt_cell (E₀ q : ℝ) (hE : 0 < E₀) (hq : 1 < q) :
    0 < vertexEnergy E₀ (stateWeight q 1) (stateWeight q 0) ∧
      vertexEnergy E₀ (stateWeight q 1) (stateWeight q 0) < 2 * E₀ * Real.log q ∧
      vertexEnergy E₀ (stateWeight q 1) (stateWeight q 0) ≤ E₀ * ((q - q⁻¹) ^ 2 / 2) := by
  have hq0 : 0 < q := by linarith
  have hsum : q + q⁻¹ ≠ 0 := by positivity
  have h10 : (1 : Fin 2) ≠ 0 := by decide
  have hratio : stateWeight q 1 / stateWeight q 0 = (q ^ 2 + q⁻¹ ^ 2) / 2 := by
    simp only [stateWeight, h10, ↓reduceIte]
    field_simp
  unfold vertexEnergy
  rw [hratio]
  refine ⟨mul_pos hE (log_ratio_pos q hq), ?_, ?_⟩
  · have := log_ratio_lt_cell q hq; nlinarith
  · exact mul_le_mul_of_nonneg_left (log_ratio_le q hq0) hE.le

end QOU.QBeta.YoungChannelVertex
