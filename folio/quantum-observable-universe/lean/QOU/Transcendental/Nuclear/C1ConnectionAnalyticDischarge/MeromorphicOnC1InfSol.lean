import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.MeromorphicOnC1ZeroSol

/-!
# `C1ConnectionAnalyticDischarge`, step 16 of 33: `meromorphicOn_c1InfSol`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 meromorphicOn_c1InfSol
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Meromorphy of `c1InfSol P T` on the whole punctured plane `ℂ \ {0}`. -/
theorem meromorphicOn_c1InfSol {P : ℝ} (hP : 1 < P) {T : ℂ} (hT : T ≠ 0) :
    MeromorphicOn (c1InfSol P T) {(0 : ℂ)}ᶜ := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  have hp1 : 1 < ‖((P ^ 2 : ℝ) : ℂ)‖ := by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
    exact one_lt_pow₀ hP (by norm_num)
  have hp2 : (((P ^ 2 : ℝ) : ℂ)) ^ 2 ≠ 1 := by
    intro h1
    have hn : ‖(((P ^ 2 : ℝ) : ℂ)) ^ 2‖ = 1 := by rw [h1, norm_one]
    rw [norm_pow] at hn; nlinarith
  have hH : AnalyticOnNhd ℂ (infSideSeries ((P ^ 2 : ℝ) : ℂ) T) Set.univ :=
    analyticOnNhd_infSideSeries _ T hp1 hp2
  have hθ : AnalyticOnNhd ℂ (qThetaC P) {(0 : ℂ)}ᶜ :=
    (differentiableOn_qThetaC P hP).analyticOnNhd isOpen_compl_singleton
  intro z hz0
  have hz_ne : z ≠ 0 := hz0
  have hnum : AnalyticAt ℂ (fun w => infSideSeries ((P ^ 2 : ℝ) : ℂ) T w⁻¹) z :=
    (hH z⁻¹ trivial).comp_of_eq (analyticAt_id.inv hz_ne) rfl
  have hden : AnalyticAt ℂ (fun w => qThetaC P (w / T)) z :=
    (hθ (z / T) (div_ne_zero hz_ne hT)).comp_of_eq
      (analyticAt_id.div analyticAt_const hT) rfl
  exact hnum.meromorphicAt.div hden.meromorphicAt

end QOU.QBeta.C1Analytic
