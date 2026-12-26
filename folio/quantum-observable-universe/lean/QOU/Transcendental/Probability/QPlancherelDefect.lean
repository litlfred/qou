import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Transcendental.Probability.QPlancherelMeanRows
import QOU.Transcendental.Probability.QPlancherelMeanWeight

/-!
# The mean defect is `O(log n)`

The defect of a word is the sum of its letters minus `b(λ)`, `λ` its insertion shape. For words of
`n` independent geometric letters its mean is
`defectMean q n = n q / (1 - q) - ∑_λ M_{n,q}(λ) b(λ)`. For `0 < q < 1`

`defectMean q n ≤ q / (1 - q)³ · (log n / log(1/q) + 1 + 1 / (1 - q))`.

Archimedean step: T3 defectMean_le_log

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

open Finset QOU.Mathlib QOU.SchurWeyl
open QOU.QBeta.WenzlWeight (nPart)

namespace QOU.QPlancherelProcess

/-- The mean defect of a word of `n` geometric letters. -/
noncomputable def defectMean (q : ℝ) (n : ℕ) : ℝ :=
  n * (q / (1 - q)) - ∑ μ : Level n, qPlancherel q μ.1 * (nPart μ.1 : ℝ)

theorem qPlancherel_nonneg {q : ℝ} (h0 : 0 < q) {n : ℕ} (μ : Level n) : 0 ≤ qPlancherel q μ.1 := by
  have hq : ∀ k, 0 < k → IsUnit (qnum q k) := fun k hk => (qnum_pos h0 hk).ne'.isUnit
  rw [qPlancherel_eq hq, Ring.inverse_eq_inv']
  exact mul_nonneg (mul_nonneg (pow_nonneg h0.le _) (inv_nonneg.mpr (hookProd_pos h0 _).le))
    (Nat.cast_nonneg _)

theorem sum_qPlancherel {q : ℝ} (h0 : 0 < q) (n : ℕ) : ∑ μ : Level n, qPlancherel q μ.1 = 1 :=
  (feray_meliot_proposition_2_1 (fun _ hk => (qnum_pos h0 hk).ne'.isUnit) n).2.2

theorem defectMean_le {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (n M : ℕ) :
    defectMean q n ≤ q / (1 - q) ^ 3 * (M + n * (q ^ M / (1 - q))) := by
  have hp : 0 < 1 - q := sub_pos.mpr h1
  have h2 : ∑ μ : Level n, qPlancherel q μ.1 *
      (n * (q / (1 - q)) - μ.1.colLen 0 * (q / (1 - q) ^ 3)) ≤
        ∑ μ : Level n, qPlancherel q μ.1 * (nPart μ.1 : ℝ) := by
    rw [sum_qPlancherel_mul_nPart h0]
    refine sum_le_sum fun μ _ => mul_le_mul_of_nonneg_left ?_ (qPlancherel_nonneg h0 μ)
    have := le_sum_hook_mean h0 h1 μ.1
    rwa [μ.2] at this
  have h3 : ∑ μ : Level n, qPlancherel q μ.1 *
      (n * (q / (1 - q)) - μ.1.colLen 0 * (q / (1 - q) ^ 3)) = n * (q / (1 - q)) -
        q / (1 - q) ^ 3 * ∑ μ : Level n, qPlancherel q μ.1 * (μ.1.colLen 0 : ℝ) := by
    simp only [mul_sub, sum_sub_distrib, ← sum_mul, sum_qPlancherel h0, one_mul, mul_sum]
    exact congrArg _ (sum_congr rfl fun μ _ => by ring)
  have h4 := mul_le_mul_of_nonneg_left (sum_qPlancherel_mul_rows_le h0 h1 n M)
    (div_nonneg h0.le (pow_nonneg hp.le 3))
  rw [defectMean]
  linarith

/-- **The mean defect is `O(log n)`.** -/
-- Ref: [feray-meliot2012] Theorem 1
theorem defectMean_le_log {q : ℝ} (h0 : 0 < q) (h1 : q < 1) {n : ℕ} (hn : 0 < n) :
    defectMean q n ≤ q / (1 - q) ^ 3 * (Real.log n / Real.log q⁻¹ + 1 + 1 / (1 - q)) := by
  have hp : 0 < 1 - q := sub_pos.mpr h1
  have hn' : (0 : ℝ) < n := Nat.cast_pos.mpr hn
  have hl : 0 < Real.log q⁻¹ := Real.log_pos (one_lt_inv₀ h0 |>.mpr h1)
  have hl0 : 0 ≤ Real.log n / Real.log q⁻¹ := div_nonneg (Real.log_natCast_nonneg n) hl.le
  refine (defectMean_le h0 h1 n ⌈Real.log n / Real.log q⁻¹⌉₊).trans
    (mul_le_mul_of_nonneg_left ?_ (div_nonneg h0.le (pow_nonneg hp.le 3)))
  refine add_le_add (Nat.ceil_lt_add_one hl0).le ?_
  have hM := Nat.le_ceil (Real.log n / Real.log q⁻¹)
  generalize ⌈Real.log n / Real.log q⁻¹⌉₊ = M at hM ⊢
  rw [div_le_iff₀ hl] at hM
  have hq : (n : ℝ) * q ^ M ≤ 1 := by
    rw [← Real.log_nonpos_iff (by positivity), Real.log_mul hn'.ne' (by positivity), Real.log_pow]
    rw [Real.log_inv] at hM
    linarith
  rw [← mul_div_assoc]
  exact (div_le_div_iff_of_pos_right hp).mpr hq

end QOU.QPlancherelProcess
