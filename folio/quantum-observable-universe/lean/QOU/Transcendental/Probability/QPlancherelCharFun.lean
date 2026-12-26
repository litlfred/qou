import QOU.Transcendental.MathlibExt.ExpChordLength
import QOU.Transcendental.MathlibExt.TrigSumPower
import QOU.Transcendental.Probability.QPlancherelDefectLimit
import QOU.Transcendental.Probability.QPlancherelWordCharFun

/-!
# Characteristic functions of the rescaled rows

Let `0 < q < 1`, let `λ` have law `M_{n,q}`, and write `pᵢ = (1 - q) qⁱ`. For real `t₀, …, t_{k-1}`
put `X = ∑ᵢ tᵢ (λᵢ - n pᵢ)`. Then `E e^{i X / √n} → e^{-V/2}`, `V = ∑ pᵢ tᵢ² - (∑ pᵢ tᵢ)²`.

Archimedean step: T3 tendsto_mean_exp_rowDev

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2,
Theorem 2.
-/

set_option autoImplicit false

open Finset Filter Topology QOU.Mathlib

namespace QOU.QPlancherelProcess

/-- **The characteristic functions converge.** -/
-- Ref: [feray-meliot2012] Theorem 2
theorem tendsto_mean_exp_rowDev {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (k : ℕ) (t : ℕ → ℝ) :
    Tendsto (fun n : ℕ => ∑ μ : Level n, qPlancherel q μ.1 •
      Complex.exp ((rowDev q k t μ / √n : ℝ) * Complex.I)) atTop
      (𝓝 (Complex.exp (-(rowVar q k t / 2 : ℝ)))) := by
  have hT : 0 ≤ ∑ i ∈ range k, |t i| := sum_nonneg fun i _ => abs_nonneg _
  have hmain := Complex.tendsto_trigSum_pow (range (k + 1)) (merged q k) (centred q k t)
    (sum_merged q k) (sum_merged_centred q k t)
  rw [sum_merged_centred_sq] at hmain
  have hdiff := ((tendsto_defectMean_div_sqrt h0 h1).const_mul (∑ i ∈ range k, |t i|))
  rw [mul_zero] at hdiff
  have hz : Tendsto (fun n : ℕ => (∑ μ : Level n, qPlancherel q μ.1 •
      Complex.exp ((rowDev q k t μ / √n : ℝ) * Complex.I)) - (∑ a ∈ range (k + 1),
        ((merged q k a : ℝ) : ℂ) * Complex.exp ((centred q k t a / √n : ℝ) * Complex.I)) ^ n)
      atTop (𝓝 0) := by
    refine squeeze_zero_norm (fun n => ?_) hdiff
    refine (norm_sum_qPlancherel_sub_le h0 h1 _ (fun m w => Complex.exp
      (((∑ j, centred q k t (w j)) / √n : ℝ) * Complex.I))
      (div_nonneg hT (Real.sqrt_nonneg n)) (fun m w => ?_)
      (tendsto_words_exp h0 h1 k t n √n)).trans (le_of_eq (by ring))
    refine (Complex.norm_exp_mul_I_sub_le _ _).trans ?_
    rw [← sub_div, abs_div, abs_of_nonneg (Real.sqrt_nonneg _), div_mul_eq_mul_div]
    exact div_le_div_of_nonneg_right (abs_rowDev_sub_le q k t w) (Real.sqrt_nonneg _)
  simpa only [sub_add_cancel, zero_add] using hz.add hmain

end QOU.QPlancherelProcess
