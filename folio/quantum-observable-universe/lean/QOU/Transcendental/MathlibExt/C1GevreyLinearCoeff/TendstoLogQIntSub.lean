import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff.TendstoQIntAtTop
import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff

/-!
# `C1GevreyLinearCoeff`, step 3 of 11: `tendsto_log_qInt_sub`

Split from `QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_log_qInt_sub
-/

namespace C1GevreyLinearCoeff

open Filter Topology Real

open QOU.Core.C1GevreyLinearCoeffAlgebra

variable {q : ℝ}

/-- `log [n]_q − n·log q → −log(q − q⁻¹)`. -/
theorem tendsto_log_qInt_sub (hq : 1 < q) :
    Tendsto (fun n : ℕ => Real.log (qIntBal q n) - n * Real.log q) atTop
      (𝓝 (-Real.log (q - q⁻¹))) := by
  have hq0 : 0 < q := by linarith
  have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0.ne'
  have hh := sub_inv_pos hq hqi
  have hqi0 : 0 ≤ q⁻¹ := inv_nonneg.mpr hq0.le
  have hqi1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  -- (q⁻ⁿ)² → 0
  have hsmall : Tendsto (fun n : ℕ => (q⁻¹ ^ n) ^ 2) atTop (𝓝 0) := by
    have := (tendsto_pow_atTop_nhds_zero_of_lt_one hqi0 hqi1).pow 2
    simpa using this
  have hlog1 : Tendsto (fun n : ℕ => Real.log (1 - (q⁻¹ ^ n) ^ 2)) atTop (𝓝 0) := by
    have hc : ContinuousAt Real.log (1 - 0) := by
      apply Real.continuousAt_log; norm_num
    have := hc.tendsto.comp (tendsto_const_nhds.sub hsmall)
    simpa [Function.comp_def] using this
  refine (hlog1.sub_const (Real.log (q - q⁻¹))).congr' ?_ |>.trans (by simp)
  · filter_upwards [eventually_ge_atTop 1] with n hn
    have hn0 : n ≠ 0 := by omega
    have hp : (q⁻¹ ^ n) ^ 2 < 1 := by
      have : q⁻¹ ^ n < 1 := pow_lt_one₀ hqi0 hqi1 hn0
      have h0 : 0 ≤ q⁻¹ ^ n := pow_nonneg hqi0 n
      nlinarith
    have hA : 0 < q ^ n := pow_pos hq0 n
    have hB : 0 < 1 - (q⁻¹ ^ n) ^ 2 := by linarith
    rw [qIntBal, qInt_eq (q - q⁻¹)⁻¹ hqi n, ← div_eq_mul_inv,
      Real.log_div (by positivity) hh.ne', Real.log_mul hA.ne' hB.ne', Real.log_pow]
    ring

end C1GevreyLinearCoeff
