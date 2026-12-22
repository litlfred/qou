import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.C1InfSolSatisfiesRamifiedC1

/-!
# `C1ConnectionAnalyticDischarge`, step 20 of 33: `analyticOnNhd_zeroCasoratianBracket`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 analyticOnNhd_zeroCasoratianBracket
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-! ## §3. Non-Vanishing Casoratians, Connection Matrix `P`, Ellipticity, and Pole Completeness -/

/-- Holomorphic `0`-side Casoratian bracket
`B₀(z) = t₂ G_{t₁}(z) G_{t₂}(P² z) - t₁ G_{t₂}(z) G_{t₁}(P² z)`. -/
noncomputable def zeroCasoratianBracket (P : ℝ) (t₁ t₂ z : ℂ) : ℂ :=
  let p : ℂ := ((P ^ 2 : ℝ) : ℂ)
  let q : ℂ := ((P ^ 4 : ℝ) : ℂ)
  t₂ * zeroSideSeries p q t₁ z * zeroSideSeries p q t₂ (p * z) -
    t₁ * zeroSideSeries p q t₂ z * zeroSideSeries p q t₁ (p * z)

/-- Analyticity of `zeroCasoratianBracket` on `Metric.ball 0 (P ^ 2)⁻¹`. -/
theorem analyticOnNhd_zeroCasoratianBracket {P : ℝ} (hP : 1 < P) {t₁ t₂ : ℂ}
    (ht₁ : t₁ ≠ 0) (ht₂ : t₂ ≠ 0) :
    AnalyticOnNhd ℂ (zeroCasoratianBracket P t₁ t₂) (Metric.ball (0 : ℂ) (P ^ 2)⁻¹) := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  have hP2 : 1 < P ^ 2 := one_lt_pow₀ hP (by norm_num)
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  set q : ℂ := ((P ^ 4 : ℝ) : ℂ)
  have hp_norm : ‖p‖ = P ^ 2 := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
  have hp1 : 1 < ‖p‖ := by rwa [hp_norm]
  have hG1 := analyticOnNhd_zeroSideSeries p q t₁ ht₁ hp1
  have hG2 := analyticOnNhd_zeroSideSeries p q t₂ ht₂ hp1
  intro z hz
  have hzn : ‖z‖ < (P ^ 2)⁻¹ := by simpa [mem_ball, dist_zero_right] using hz
  have hz1 : z ∈ Metric.ball (0 : ℂ) 1 := by
    rw [mem_ball, dist_zero_right]
    exact lt_trans hzn (inv_lt_one_of_one_lt₀ hP2)
  have hpz1 : p * z ∈ Metric.ball (0 : ℂ) 1 := by
    rw [mem_ball, dist_zero_right, norm_mul, hp_norm]
    have hlt := mul_lt_mul_of_pos_left hzn (by positivity : (0 : ℝ) < P ^ 2)
    rwa [mul_inv_cancel₀ (by positivity)] at hlt
  have hG1p : AnalyticAt ℂ (fun w => zeroSideSeries p q t₁ (p * w)) z :=
    (hG1 (p * z) hpz1).comp_of_eq (analyticAt_const.mul analyticAt_id) rfl
  have hG2p : AnalyticAt ℂ (fun w => zeroSideSeries p q t₂ (p * w)) z :=
    (hG2 (p * z) hpz1).comp_of_eq (analyticAt_const.mul analyticAt_id) rfl
  unfold zeroCasoratianBracket
  exact ((analyticAt_const.mul (hG1 z hz1)).mul hG2p).sub
    ((analyticAt_const.mul (hG2 z hz1)).mul hG1p)

end QOU.QBeta.C1Analytic
