import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.QThetaCCharStep

/-!
# `C1ConnectionAnalyticDischarge`, step 19 of 33: `c1InfSol_satisfiesRamifiedC1`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 c1InfSol_satisfiesRamifiedC1
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- **`c1InfSol` satisfies the ramified C1 operator on all of `ℂ*` off `θ_P(z/T) = 0`
(`qou-c1ln` Row 4b).** -/
theorem c1InfSol_satisfiesRamifiedC1 {P : ℝ} (hP : 1 < P) {T z : ℂ}
    (hT : T ^ 2 * (((P ^ 2 : ℝ) : ℂ)) ^ 3 = (((P ^ 2 : ℝ) : ℂ)) ^ 2 - 1)
    (hz0 : z ≠ 0) (hθ : qThetaC P (z / T) ≠ 0) :
    SatisfiesRamifiedC1At ((P ^ 2 : ℝ) : ℂ) (c1InfSol P T) z := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp1 : 1 < ‖p‖ := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
    exact one_lt_pow₀ hP (by norm_num)
  have hp_ne : p ≠ 0 := norm_pos_iff.mp (lt_trans zero_lt_one hp1)
  have hT_ne : T ≠ 0 := by
    intro h0
    rw [h0, sq, zero_mul, zero_mul] at hT
    have hn : ‖p ^ 2‖ = 1 := by rw [sub_eq_zero.mp hT.symm, norm_one]
    rw [norm_pow] at hn; nlinarith
  have hθ1 : qThetaC P ((p * z) / T) = (z / T) * qThetaC P (z / T) := by
    rw [mul_div_assoc, hpdef]
    exact qThetaC_fe_p hP0 (div_ne_zero hz0 hT_ne)
  have hθ2 : qThetaC P ((p * (p * z)) / T) = (p * (z / T) ^ 2) * qThetaC P (z / T) := by
    have hd : (p * (p * z)) / T = ((P ^ 2 : ℝ) : ℂ) * ((p * z) / T) := by
      rw [← hpdef, mul_div_assoc]
    rw [hd, qThetaC_fe_p hP0 (div_ne_zero (mul_ne_zero hp_ne hz0) hT_ne), hθ1, mul_div_assoc]
    ring
  have hbr := infSideSeries_bracket_eq_zero hp1 hT z⁻¹
  have hu1 : z⁻¹ * p⁻¹ = (p * z)⁻¹ := by rw [mul_inv_rev, mul_comm]
  have hu2 : z⁻¹ * (p⁻¹) ^ 2 = (p * (p * z))⁻¹ := by
    rw [sq, mul_inv_rev, mul_inv_rev]
    ring
  rw [hu1, hu2] at hbr
  set H2 := infSideSeries p T (p * (p * z))⁻¹
  set H1 := infSideSeries p T (p * z)⁻¹
  set H0 := infSideSeries p T z⁻¹
  have hbr_clr : T ^ 2 * (p ^ 4 * z ^ 2 - 1) * H2 =
      p * (p ^ 2 - 1) * T * z * H1 + p * (p ^ 2 - 1) * z ^ 2 * H0 := by
    have hc := congrArg (fun x => p * z ^ 2 * x) hbr
    try dsimp only at hc
    have hL : p * z ^ 2 * (T ^ 2 / p * (p ^ 4 - (z⁻¹) ^ 2) * H2) =
        T ^ 2 * (p ^ 4 * z ^ 2 - 1) * H2 := by field_simp
    have hR : p * z ^ 2 * ((p ^ 2 - 1) * T * z⁻¹ * H1 + (p ^ 2 - 1) * H0) =
        p * (p ^ 2 - 1) * T * z * H1 + p * (p ^ 2 - 1) * z ^ 2 * H0 := by field_simp
    rw [hL, hR] at hc
    exact hc
  unfold SatisfiesRamifiedC1At c1InfSol
  change (p ^ 4 * z ^ 2 - 1) * (H2 / qThetaC P ((p * (p * z)) / T)) =
    (p ^ 2 - 1) * (H1 / qThetaC P ((p * z) / T)) +
      (p ^ 2 - 1) * (H0 / qThetaC P (z / T))
  rw [hθ2, hθ1]
  set Θ0 := qThetaC P (z / T)
  field_simp
  linear_combination hbr_clr

end QOU.QBeta.C1Analytic
