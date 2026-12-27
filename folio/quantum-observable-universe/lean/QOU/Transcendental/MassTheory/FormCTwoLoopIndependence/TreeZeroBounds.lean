import Mathlib.Topology.Order.IntermediateValue
import QOU.Core.TwoLoopCubicWindow
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.FormCPinnedIffFixedPoint

/-!
# `FormCTwoLoopIndependence`: `treeZero_bounds`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 treeZero_bounds
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Core.TwoLoopCubicWindow

/-- Size of the tree term: it dominates `h²` and `9 q`. -/
theorem treeZero_bounds {q : ℝ} (hq : 1 < q) :
    (hHecke q) ^ 2 + 3 ≤ treeZero q ∧ 9 * q ≤ treeZero q := by
  have hi := inv_lt_one_of_one_lt₀ hq
  have hi0 : 0 ≤ q⁻¹ := by positivity
  have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ (by linarith)
  have h3 : qIntBal q 3 = (hHecke q) ^ 2 + 3 := by
    rw [QOU.QInteger.qIntBal_def, div_eq_iff (by linarith),
      show hHecke q = q - q⁻¹ by simp [hHecke, QStep.stepTwo]]
    linear_combination (3 * q - 3 * q⁻¹) * hqi
  have mono : ∀ n : ℕ, 3 ≤ n → (hHecke q) ^ 2 + 3 ≤ qIntBal q n := fun n hn => by
    rw [← h3, QOU.QInteger.qIntBal_def, QOU.QInteger.qIntBal_def]
    apply div_le_div_of_nonneg_right _ (by linarith)
    have h1 := pow_le_pow_right₀ hq.le hn
    have h2 := pow_le_pow_of_le_one hi0 hi.le hn
    linarith
  have h9 := mono 9 (by norm_num)
  have h10 := mono 10 (by norm_num)
  have hs := sq_nonneg (hHecke q)
  have ha : 0 < (2 * 4 : ℝ) / bringSurfaceArea := by
    unfold bringSurfaceArea bringFundamentalTriangleArea
    have := Real.pi_pos
    apply div_pos (by norm_num); linarith
  have h910 : 3 * ((hHecke q) ^ 2 + 3) ≤ qIntBal q 9 * qIntBal q 10 := by nlinarith
  have hq' : qIntBal q 9 * qIntBal q 10 ≤ q * (qIntBal q 9 * qIntBal q 10) :=
    le_mul_of_one_le_left (by nlinarith) hq.le
  have hq9 : q * 9 ≤ q * (qIntBal q 9 * qIntBal q 10) :=
    mul_le_mul_of_nonneg_left (by nlinarith) (by linarith)
  unfold treeZero
  constructor <;> nlinarith

end QOU.Archimedean.FormCTwoLoopIndependence
