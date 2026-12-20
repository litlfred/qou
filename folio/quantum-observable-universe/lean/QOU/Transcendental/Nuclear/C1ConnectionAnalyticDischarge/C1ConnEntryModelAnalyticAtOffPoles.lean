import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.C1ConnMatrixElliptic

/-!
# `C1ConnectionAnalyticDischarge`, step 32 of 33: `c1ConnEntryModel_analyticAt_off_poles`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 c1ConnEntryModel_analyticAt_off_poles
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- **Pole-locus completeness (`qou-c1ln` Row 5):** the reduced meromorphic model of column `j`
(`TT = +T` for `j = 0`, `TT = -T` for `j = 1`) is **analytic** at every `z ∈ ball 0 (P²)⁻¹ \ {0}`
outside the two exact `P²`-orbits `-P^{2ℤ}` and `-TT · P^{2ℤ}`. -/
theorem c1ConnEntryModel_analyticAt_off_poles {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5)
    {t₁ t₂ tRow tNum TT z : ℂ}
    (hfac : ∀ t : ℂ, C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = (t - t₁) * (t - t₂))
    (hne : t₁ ≠ t₂) (htRow : tRow ≠ 0) (htNum : tNum ≠ 0) (hTT : TT ≠ 0)
    (hzD : z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)})
    (hnot_art : ∀ k : ℤ, z ≠ -((P ^ (2 * k) : ℝ) : ℂ))
    (hnot_int : ∀ k : ℤ, z ≠ -TT * ((P ^ (2 * k) : ℝ) : ℂ)) :
    AnalyticAt ℂ
      (fun w => (qThetaC P (w / tNum) / (qThetaC P w * qThetaC P (w / TT))) *
        c1EntryHolomorphic P t₁ t₂ tRow TT w) z := by
  have hz0 : z ≠ 0 := by simpa using hzD.2
  have hθ_an : AnalyticOnNhd ℂ (qThetaC P) {(0 : ℂ)}ᶜ :=
    (differentiableOn_qThetaC P hP1).analyticOnNhd isOpen_compl_singleton
  have hθz_ne : qThetaC P z ≠ 0 := by
    intro h0
    obtain ⟨k, hk⟩ := (qThetaC_eq_zero_iff P hP1 z hz0).mp h0
    exact hnot_art k hk
  have hθTT_ne : qThetaC P (z / TT) ≠ 0 := by
    intro h0
    obtain ⟨k, hk⟩ := (qThetaC_eq_zero_iff P hP1 (z / TT) (div_ne_zero hz0 hTT)).mp h0
    apply hnot_int k
    have := (div_eq_iff hTT).mp hk
    linear_combination this
  have ha_num : AnalyticAt ℂ (fun w => qThetaC P (w / tNum)) z :=
    (hθ_an (z / tNum) (div_ne_zero hz0 htNum)).comp_of_eq
      (analyticAt_id.div analyticAt_const htNum) rfl
  have ha_den1 : AnalyticAt ℂ (qThetaC P) z := hθ_an z hz0
  have ha_den2 : AnalyticAt ℂ (fun w => qThetaC P (w / TT)) z :=
    (hθ_an (z / TT) (div_ne_zero hz0 hTT)).comp_of_eq
      (analyticAt_id.div analyticAt_const hTT) rfl
  have ha_hol := analyticOnNhd_c1EntryHolomorphic (TT := TT) hP1 hP5 hfac hne htRow z hzD
  exact (ha_num.div (ha_den1.mul ha_den2) (mul_ne_zero hθz_ne hθTT_ne)).mul ha_hol

end QOU.QBeta.C1Analytic
