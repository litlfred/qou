import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.InfCasoratianBracketZero

/-!
# `C1ConnectionAnalyticDischarge`, step 24 of 33: `infCasoratianBracket_step`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 infCasoratianBracket_step
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Exact functional step `(p⁴ - u²) C_∞(u p⁻¹) = p⁴ C_∞(u)` on all of `ℂ`. -/
theorem infCasoratianBracket_step {P : ℝ} (hP : 1 < P) {T : ℂ}
    (hT : T ^ 2 * (((P ^ 2 : ℝ) : ℂ)) ^ 3 = (((P ^ 2 : ℝ) : ℂ)) ^ 2 - 1) (u : ℂ) :
    ((((P ^ 2 : ℝ) : ℂ)) ^ 4 - u ^ 2) *
        infCasoratianBracket P T (u * (((P ^ 2 : ℝ) : ℂ))⁻¹) =
      (((P ^ 2 : ℝ) : ℂ)) ^ 4 * infCasoratianBracket P T u := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp1 : 1 < ‖p‖ := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
    exact one_lt_pow₀ hP (by norm_num)
  have hp_ne : p ≠ 0 := norm_pos_iff.mp (lt_trans zero_lt_one hp1)
  have hp2_ne : p ^ 2 - 1 ≠ 0 := by
    intro h0
    have hn : ‖p ^ 2‖ = 1 := by rw [sub_eq_zero.mp h0, norm_one]
    rw [norm_pow] at hn; nlinarith
  have hmT : (-T) ^ 2 * p ^ 3 = p ^ 2 - 1 := by simpa using hT
  have hb_pos := infSideSeries_bracket_eq_zero hp1 hT u
  have hb_neg := infSideSeries_bracket_eq_zero hp1 hmT u
  have hmul : (p ^ 2 - 1) * (T ^ 2 / p) *
      (((p ^ 4 - u ^ 2) * infCasoratianBracket P T (u * p⁻¹)) -
        p ^ 4 * infCasoratianBracket P T u) = 0 := by
    have hu2 : u * p⁻¹ * p⁻¹ = u * (p⁻¹) ^ 2 := by ring
    have hT_div : T ^ 2 / p * p ^ 4 = p ^ 2 - 1 := by
      have : T ^ 2 / p * p ^ 4 = T ^ 2 * p ^ 3 := by field_simp
      rw [this, hT]
    change (p ^ 2 - 1) * (T ^ 2 / p) *
      ((p ^ 4 - u ^ 2) *
          (infSideSeries p T (u * p⁻¹) * infSideSeries p (-T) (u * p⁻¹ * p⁻¹) +
            infSideSeries p (-T) (u * p⁻¹) * infSideSeries p T (u * p⁻¹ * p⁻¹)) -
        p ^ 4 *
          (infSideSeries p T u * infSideSeries p (-T) (u * p⁻¹) +
            infSideSeries p (-T) u * infSideSeries p T (u * p⁻¹))) = 0
    rw [hu2]
    have hmT2 : (-T) ^ 2 / p = T ^ 2 / p := by ring
    rw [hmT2] at hb_neg
    linear_combination
      (p ^ 2 - 1) * infSideSeries p (-T) (u * p⁻¹) * hb_pos +
        (p ^ 2 - 1) * infSideSeries p T (u * p⁻¹) * hb_neg -
        (p ^ 2 - 1) *
          (infSideSeries p T u * infSideSeries p (-T) (u * p⁻¹) +
            infSideSeries p (-T) u * infSideSeries p T (u * p⁻¹)) * hT_div
  have hT2_ne : T ^ 2 / p ≠ 0 := by
    intro h0
    have hT0 : T ^ 2 = 0 := (div_eq_zero_iff.mp h0).resolve_right hp_ne
    rw [hT0, zero_mul] at hT
    exact hp2_ne hT.symm
  exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left (mul_ne_zero hp2_ne hT2_ne))

end QOU.QBeta.C1Analytic
