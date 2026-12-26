import QOU.Transcendental.Probability.QPlancherelDefectLimit
import QOU.Transcendental.Probability.QPlancherelRowMean

/-!
# Law of large numbers for the q-Plancherel measure

Let `0 < q < 1` and let `λ` have law `M_{n,q}`. For every row `i ≥ 0`, `λᵢ / n → (1 - q) qⁱ` in
mean, `E |λᵢ / n - (1 - q) qⁱ| → 0` (`tendsto_mean_abs_rowLen`), and hence in probability
(`tendsto_prob_rowLen`).

Archimedean step: T3 tendsto_mean_abs_rowLen

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2,
Theorem 1.
-/

set_option autoImplicit false

open Finset Filter Topology QOU.Mathlib

namespace QOU.QPlancherelProcess

/-- **Law of large numbers**, in mean. -/
-- Ref: [feray-meliot2012] Theorem 1
theorem tendsto_mean_abs_rowLen {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (i : ℕ) :
    Tendsto (fun n : ℕ => ∑ μ : Level n, qPlancherel q μ.1 *
      |(μ.1.rowLen i : ℝ) / n - (1 - q) * q ^ i|) atTop (𝓝 0) := by
  have hs : Tendsto (fun n : ℕ => (√n)⁻¹) atTop (𝓝 0) := by
    simpa [Real.sqrt_inv, Function.comp_def] using
      (Real.continuous_sqrt.tendsto 0).comp (tendsto_inverse_atTop_nhds_zero_nat)
  have hU := hs.add ((tendsto_defectMean_div_sqrt h0 h1).mul hs)
  simp only [mul_zero, add_zero] at hU
  refine squeeze_zero' (Eventually.of_forall fun n => sum_nonneg fun μ _ =>
    mul_nonneg (qPlancherel_nonneg h0 μ) (abs_nonneg _)) ?_ hU
  filter_upwards [eventually_gt_atTop 0] with n hn
  have hn' : (0 : ℝ) < n := Nat.cast_pos.mpr hn
  have hr : 0 < √(n : ℝ) := Real.sqrt_pos.mpr hn'
  have hss : √(n : ℝ) * √n = n := Real.mul_self_sqrt hn'.le
  have h := div_le_div_of_nonneg_right (sum_qPlancherel_abs_rowLen_le h0 h1 hn i) hn'.le
  refine le_trans (le_of_eq ?_) (h.trans (le_of_eq ?_))
  · rw [sum_div]
    refine sum_congr rfl fun μ _ => ?_
    rw [mul_div_assoc, letterWeight]
    congr 1
    rw [← abs_of_pos hn', ← abs_div, abs_of_pos hn', sub_div, mul_div_cancel_left₀ _ hn'.ne']
  · have h2 : (√(n : ℝ)) / n = (√n)⁻¹ := by
      rw [div_eq_iff hn'.ne', ← div_eq_inv_mul, eq_div_iff hr.ne', hss]
    rw [add_div, h2, div_mul_eq_mul_div, mul_div_assoc, ← h2, div_div_cancel_left' hr.ne']
    simp only [div_eq_mul_inv]

/-- **Law of large numbers**, in probability. -/
-- Ref: [feray-meliot2012] Theorem 1
theorem tendsto_prob_rowLen {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (i : ℕ) {ε : ℝ} (hε : 0 < ε) :
    Tendsto (fun n : ℕ => ∑ μ : Level n with ε ≤ |(μ.1.rowLen i : ℝ) / n - (1 - q) * q ^ i|,
      qPlancherel q μ.1) atTop (𝓝 0) := by
  have hU := (tendsto_mean_abs_rowLen h0 h1 i).div_const ε
  rw [zero_div] at hU
  refine squeeze_zero (fun n => sum_nonneg fun μ _ => qPlancherel_nonneg h0 μ) (fun n => ?_) hU
  rw [le_div_iff₀ hε, sum_mul]
  refine le_trans (sum_le_sum fun μ hμ => mul_le_mul_of_nonneg_left (mem_filter.mp hμ).2
    (qPlancherel_nonneg h0 μ)) (sum_le_sum_of_subset_of_nonneg (filter_subset _ _) fun μ _ _ =>
      mul_nonneg (qPlancherel_nonneg h0 μ) (abs_nonneg _))

end QOU.QPlancherelProcess
