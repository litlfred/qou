import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.C1ZeroSolSatisfiesRamifiedC1

/-!
# `C1ConnectionAnalyticDischarge`, step 31 of 33: `c1ConnMatrix_elliptic`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 c1ConnMatrix_elliptic
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- **Analytic `p`-ellipticity `P(P² z) = P(z)` of the ramified C1 connection matrix
(`qou-c1ln` Row 4c):** directly on the convergent overlap annulus `0 < ‖z‖ < (P ^ 2)⁻¹ ^ 2`. -/
theorem c1ConnMatrix_elliptic {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5) {t₁ t₂ T z : ℂ}
    (hfac : ∀ t : ℂ, C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = (t - t₁) * (t - t₂))
    (hT : T ^ 2 * (((P ^ 2 : ℝ) : ℂ)) ^ 3 = (((P ^ 2 : ℝ) : ℂ)) ^ 2 - 1)
    (hz0 : z ≠ 0) (hz : ‖z‖ < (P ^ 2)⁻¹ ^ 2)
    (hθ₁ : qThetaC P (z / t₁) ≠ 0) (hθ₂ : qThetaC P (z / t₂) ≠ 0)
    (hθTp : qThetaC P (z / T) ≠ 0) (hθTm : qThetaC P (z / (-T)) ≠ 0) :
    c1ConnMatrix P t₁ t₂ T (((P ^ 2 : ℝ) : ℂ) * z) = c1ConnMatrix P t₁ t₂ T z := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hP2 : 1 < P ^ 2 := one_lt_pow₀ hP1 (by norm_num)
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp_norm : ‖p‖ = P ^ 2 := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
  have hp2_ne : p ^ 2 - 1 ≠ 0 := by
    have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
    have : p ^ 2 - 1 = (((P ^ 4 - 1 : ℝ)) : ℂ) := by rw [hpdef]; push_cast; ring
    rw [this]; exact_mod_cast (sub_pos.mpr hq1).ne'
  have hden : p ^ 4 * z ^ 2 - 1 ≠ 0 := by
    intro h0
    have hn : ‖p ^ 4 * z ^ 2‖ = 1 := by rw [sub_eq_zero.mp h0, norm_one]
    rw [norm_mul, norm_pow, norm_pow, hp_norm] at hn
    have hlt : (P ^ 2) ^ 4 * ‖z‖ ^ 2 < (P ^ 2) ^ 4 * ((P ^ 2)⁻¹ ^ 2) ^ 2 :=
      mul_lt_mul_of_pos_left (pow_lt_pow_left₀ hz (norm_nonneg z) (by norm_num)) (by positivity)
    have h1 : (P ^ 2) ^ 4 * ((P ^ 2)⁻¹ ^ 2) ^ 2 = 1 := by field_simp
    linarith
  have ht₁_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₁ = 0 := by rw [hfac t₁]; ring
  have ht₂_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0 := by rw [hfac t₂]; ring
  have hmT : (-T) ^ 2 * p ^ 3 = p ^ 2 - 1 := by simpa using hT
  have hy01 := c1ZeroSol_satisfiesRamifiedC1 hP1 hP5 ht₁_ind hz0 hz hθ₁
  have hy02 := c1ZeroSol_satisfiesRamifiedC1 hP1 hP5 ht₂_ind hz0 hz hθ₂
  have hyi1 := c1InfSol_satisfiesRamifiedC1 hP1 hT hz0 hθTp
  have hyi2 := c1InfSol_satisfiesRamifiedC1 hP1 hmT hz0 hθTm
  have hY0 := fundMat2_step_of_satisfiesRamifiedC1 hy01 hy02 hden
  have hYi := fundMat2_step_of_satisfiesRamifiedC1 hyi1 hyi2 hden
  have hdetA : IsUnit (ramifiedCompanion p z).det := by
    rw [det_ramifiedCompanion, Ring.inverse_eq_inv, ← div_eq_mul_inv]
    exact Ne.isUnit (div_ne_zero (neg_ne_zero.mpr hp2_ne) hden)
  exact connectionMatrix2_elliptic p z (ramifiedCompanion p) (c1FundZero P t₁ t₂)
    (c1FundInf P T) hY0 hYi hdetA

end QOU.QBeta.C1Analytic
