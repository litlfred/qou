import BraidKnotOctonion.QPlancherelDefectSums
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Transcendental.Probability.QPlancherelWordLimit

/-!
# The mean defect is `O(log n)`

The defect of a word is the sum of its letters minus `b(λ)`, `λ` its insertion shape. For words of
`n` independent geometric letters, `0 < q < 1`, its mean is at most
`q / (1 - q)³ · (log n / log(1/q) + 1 + 1 / (1 - q))`.

The mean defect is at most `q / (1 - q)³` times the mean number of rows. That number is at most
`M + n q^M / (1 - q)` for every `M`, by comparison with words, and `M` near `log n / log(1/q)` gives
the bound.

Archimedean step: T3 defectMean_le_log

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

open Finset Filter Topology QOU.Mathlib

namespace QOU.QPlancherelProcess

/-- **The mean defect is `O(log n)`.** -/
-- Ref: [feray-meliot2012] Theorem 1
theorem defectMean_le_log {q : ℝ} (h0 : 0 < q) (h1 : q < 1) {n : ℕ} (hn : 0 < n) :
    defectMean q (1 - q)⁻¹ n ≤
      q * (1 - q)⁻¹ ^ 3 * (Real.log n / Real.log q⁻¹ + 1 + (1 - q)⁻¹) := by
  have hq : ∀ k, 0 < k → IsUnit (qnum q k) := fun k hk => (qnum_pos h0 hk).ne'.isUnit
  have hp : 0 < 1 - q := sub_pos.mpr h1
  have hr : (1 - q)⁻¹ * (1 - q) = 1 := inv_mul_cancel₀ hp.ne'
  have hr0 : 0 < (1 - q)⁻¹ := inv_pos.mpr hp
  have hn' : (0 : ℝ) < n := Nat.cast_pos.mpr hn
  have hl : 0 < Real.log q⁻¹ := Real.log_pos (one_lt_inv₀ h0 |>.mpr h1)
  have hl0 : 0 ≤ Real.log n / Real.log q⁻¹ := div_nonneg (Real.log_natCast_nonneg n) hl.le
  refine (defectMean_le h0 h1 hr hq n).trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
  have hrows : ∀ M : ℕ, ∑ μ : Level n, qPlancherel q μ.1 * (μ.1.colLen 0 : ℝ) ≤
      M + n * (q ^ M * (1 - q)⁻¹) := fun M =>
    le_of_tendsto' (tendsto_sum_words h0 h1 fun μ : Level n => (μ.1.colLen 0 : ℝ))
      fun m => sum_words_rows_le h0 h1 hr n m M
  refine (hrows ⌈Real.log n / Real.log q⁻¹⌉₊).trans (add_le_add (Nat.ceil_lt_add_one hl0).le ?_)
  have hM := Nat.le_ceil (Real.log n / Real.log q⁻¹)
  generalize ⌈Real.log n / Real.log q⁻¹⌉₊ = M at hM ⊢
  rw [div_le_iff₀ hl] at hM
  have hqM : (n : ℝ) * q ^ M ≤ 1 := by
    rw [← Real.log_nonpos_iff (by positivity), Real.log_mul hn'.ne' (by positivity), Real.log_pow]
    rw [Real.log_inv] at hM
    linarith
  rw [← mul_assoc]
  exact mul_le_of_le_one_left hr0.le hqM

end QOU.QPlancherelProcess
