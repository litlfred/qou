import Mathlib.Topology.Order.IntermediateValue
import QOU.Core.TwoLoopCubicWindow
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.Independent

/-!
# `FormCTwoLoopIndependence`: `formCCoeff_lt`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 formCCoeff_lt
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Core.TwoLoopCubicWindow

/-- The two-loop term is smaller than the one-loop correction `h² H` once `π < 48 h`. -/
theorem formCCoeff_lt {q : ℝ} (hq : 1 < q) (hh : Real.pi < 48 * hHecke q) :
    formCCoeff q < (hHecke q) ^ 2 * habiroNorm q := by
  have hq0 : 0 < q := by linarith
  have hπ := Real.pi_pos
  have hH := habiroNorm_pos hq0
  have hHecke_eq : hHecke q = q - q⁻¹ := by simp [hHecke, QStep.stepTwo]
  have hpos : 0 < hHecke q := by
    have := inv_lt_one_of_one_lt₀ hq
    rw [hHecke_eq]; linarith
  have hu : 1 - (q ^ 2)⁻¹ ≤ hHecke q := by
    have e : 1 - (q ^ 2)⁻¹ = q⁻¹ * hHecke q := by rw [hHecke_eq]; field_simp
    rw [e]; exact mul_le_of_le_one_left hpos.le (inv_lt_one_of_one_lt₀ hq).le
  have hd : deltaB3 q ≤ Real.pi ^ 2 / 6 * hHecke q :=
    (deltaB3_le hq.le).trans (mul_le_mul_of_nonneg_left hu (by positivity))
  have hδ : deltaB3 q / (Real.pi * firstBetti 4) < (hHecke q) ^ 2 := by
    rw [div_lt_iff₀ (mul_pos hπ firstBetti_four_pos)]
    unfold firstBetti
    have := mul_lt_mul_of_pos_left hh (mul_pos hπ hpos)
    nlinarith
  unfold formCCoeff
  rw [mul_comm ((hHecke q) ^ 2)]
  exact mul_lt_mul_of_pos_left hδ hH

end QOU.Archimedean.FormCTwoLoopIndependence
