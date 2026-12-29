import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff.TendstoRatioZero
import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff

/-!
# `C1GevreyLinearCoeff`, step 7 of 11: `two_step_increment_tendsto`

Split from `QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 two_step_increment_tendsto
-/

namespace C1GevreyLinearCoeff

open Filter Topology Real

open QOU.Core.C1GevreyLinearCoeffAlgebra

variable {q : ℝ} {k : ℕ} {b : ℕ → ℝ}

/-- **Two-step log-increment (= the parity-free q-Borel radius).**
`log_q b_m − log_q b_{m+2} − (m + k) → −log_q(q − q⁻¹)`. -/
theorem two_step_increment_tendsto (hq : 1 < q) (hk : 1 ≤ k) (hb : ∀ m, 0 < b m)
    (hrec : IsC1Solution q k b) :
    Tendsto (fun m : ℕ => logb q (b m) - logb q (b (m + 2)) - ((m : ℝ) + k)) atTop
      (𝓝 (-logb q (q - q⁻¹))) := by
  have hlq : 0 < Real.log q := Real.log_pos hq
  have hr := tendsto_ratio_zero hq hk hb hrec
  have hlog1 : Tendsto (fun m => Real.log (1 + b (m + 1) / b m)) atTop (𝓝 0) := by
    have hc : ContinuousAt Real.log (1 + 0) := by
      apply Real.continuousAt_log; norm_num
    first | exact hc.tendsto.comp (tendsto_const_nhds.add hr) | simpa [Function.comp_def] using hc.tendsto.comp (tendsto_const_nhds.add hr) | (convert hc.tendsto.comp (tendsto_const_nhds.add hr) using 2 <;> simp [Function.comp_def])
  have hQ := (tendsto_log_qInt_sub hq).comp (tendsto_add_atTop_nat k)
  have hsum : Tendsto (fun m : ℕ =>
      ((Real.log (qIntBal q (m + k)) - ((m + k : ℕ) : ℝ) * Real.log q)
        - Real.log (1 + b (m + 1) / b m)) / Real.log q) atTop
      (𝓝 ((-Real.log (q - q⁻¹) - 0) / Real.log q)) :=
    (hQ.sub hlog1).div_const _
  have hlim : (-Real.log (q - q⁻¹) - 0) / Real.log q = -logb q (q - q⁻¹) := by
    unfold logb; ring
  rw [hlim] at hsum
  refine hsum.congr' ?_
  filter_upwards with m
  have hq0 : 0 < q := by linarith
  have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0.ne'
  have hd : (q - q⁻¹) * (q - q⁻¹)⁻¹ = 1 := mul_inv_cancel₀ (sub_inv_pos hq hqi).ne'
  have hQp : 0 < qIntBal q (m + k) := qInt_pos hq hqi hd (by omega)
  have hb0 := hb m; have hb1 := hb (m + 1); have hb2 := hb (m + 2)
  -- b_{m+2} = b_m (1 + r_m) / [m+k]_q
  have hrel : b (m + 2) = b m * (1 + b (m + 1) / b m) / qIntBal q (m + k) := by
    have := hrec m
    field_simp
    linarith
  have h1r : 0 < 1 + b (m + 1) / b m := by positivity
  rw [hrel]
  unfold logb
  rw [Real.log_div (by positivity) hQp.ne', Real.log_mul hb0.ne' h1r.ne']
  field_simp
  push_cast
  ring

end C1GevreyLinearCoeff
