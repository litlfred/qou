import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import QOU.Transcendental.Probability.QPlancherelTransfer

/-!
# The mean defect is negligible at the scale `√n`

Archimedean step: T3 tendsto_defectMean_div_sqrt

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

open Finset Filter Topology QOU.Mathlib

namespace QOU.QPlancherelProcess

theorem defectMean_nonneg {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (n : ℕ) : 0 ≤ defectMean q n := by
  have h : ∀ m (w : Fin n → Fin m), 0 ≤ defect w := fun m w =>
    sub_nonneg.mpr (Nat.cast_le.mpr (Schensted.nPart_le_sum _))
  have := norm_sum_qPlancherel_sub_le h0 h1 (fun _ : Level n => (0 : ℝ)) (fun _ _ => 0) one_pos.le
    (L := 0) (fun m w => by simpa using h m w) (by simp)
  simpa using this

/-- **`defectMean q n / √n → 0`.** -/
-- Ref: [feray-meliot2012] Theorem 2
theorem tendsto_defectMean_div_sqrt {q : ℝ} (h0 : 0 < q) (h1 : q < 1) :
    Tendsto (fun n : ℕ => defectMean q n / √n) atTop (𝓝 0) := by
  have hl : Tendsto (fun n : ℕ => Real.log n / √n) atTop (𝓝 0) := by
    have := ((isLittleO_log_rpow_atTop (r := 1 / 2) (by norm_num)).tendsto_div_nhds_zero).comp
      tendsto_natCast_atTop_atTop
    refine this.congr fun n => ?_
    simp [Real.sqrt_eq_rpow]
  have hs : Tendsto (fun n : ℕ => (√n)⁻¹) atTop (𝓝 0) := by
    simpa [Real.sqrt_inv, Function.comp_def] using
      (Real.continuous_sqrt.tendsto 0).comp (tendsto_inverse_atTop_nhds_zero_nat)
  have hU := ((hl.mul_const (Real.log q⁻¹)⁻¹).add (hs.const_mul (1 + 1 / (1 - q)))).const_mul
    (q / (1 - q) ^ 3)
  simp only [zero_mul, mul_zero, add_zero] at hU
  refine squeeze_zero' (Eventually.of_forall fun n =>
    div_nonneg (defectMean_nonneg h0 h1 n) (Real.sqrt_nonneg _)) ?_ hU
  filter_upwards [eventually_gt_atTop 0] with n hn
  refine (div_le_div_of_nonneg_right (defectMean_le_log h0 h1 hn) (Real.sqrt_nonneg _)).trans
    (le_of_eq ?_)
  simp only [div_eq_mul_inv]
  ring

end QOU.QPlancherelProcess
