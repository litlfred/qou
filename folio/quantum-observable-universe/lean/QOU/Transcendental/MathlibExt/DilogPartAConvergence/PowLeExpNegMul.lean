import QOU.Transcendental.MathlibExt.DilogPartAConvergence.TailBound

/-!
# `DilogPartAConvergence`, step 12 of 14: `pow_le_exp_neg_mul`

Split from `QOU.Transcendental.MathlibExt.DilogPartAConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartAConvergence.lean`.

Archimedean step: T3 pow_le_exp_neg_mul
-/

namespace DilogPartAConvergence
open _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory

/-! ### B3.5 — assembling the `ArchimedeanLimit x` instance -/

/-- `qⁿ ≤ exp(−n·(1−q))` for `0 < q` (from `log q ≤ q − 1`). -/
theorem pow_le_exp_neg_mul {q : ℝ} (hq0 : 0 < q) (n : ℕ) :
    q ^ n ≤ Real.exp (-((n : ℝ) * (1 - q))) := by
  have hlog : Real.log (q ^ n) ≤ -((n : ℝ) * (1 - q)) := by
    rw [Real.log_pow]
    have hlq : Real.log q ≤ q - 1 := Real.log_le_sub_one_of_pos hq0
    have hn : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
    nlinarith [mul_le_mul_of_nonneg_left hlq hn]
  calc q ^ n = Real.exp (Real.log (q ^ n)) := (Real.exp_log (pow_pos hq0 n)).symm
    _ ≤ Real.exp (-((n : ℝ) * (1 - q))) := Real.exp_le_exp.mpr hlog

end DilogPartAConvergence
