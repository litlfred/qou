import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.C1InfSolDeckSwap

/-!
# `C1ConnectionAnalyticDischarge`, step 15 of 33: `meromorphicOn_c1ZeroSol`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 meromorphicOn_c1ZeroSol
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Meromorphy of `c1ZeroSol P t` on the punctured unit disc `Metric.ball 0 1 \ {0}`. -/
theorem meromorphicOn_c1ZeroSol {P : ℝ} (hP : 1 < P) {t : ℂ} (ht : t ≠ 0) :
    MeromorphicOn (c1ZeroSol P t) (Metric.ball (0 : ℂ) 1 \ {(0 : ℂ)}) := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  have hp1 : 1 < ‖((P ^ 2 : ℝ) : ℂ)‖ := by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
    exact one_lt_pow₀ hP (by norm_num)
  have hθ_an : AnalyticOnNhd ℂ (qThetaC P) {(0 : ℂ)}ᶜ :=
    (differentiableOn_qThetaC P hP).analyticOnNhd isOpen_compl_singleton
  intro z hz
  have hz0 : z ≠ 0 := by simpa using hz.2
  have hz1 : z ∈ Metric.ball (0 : ℂ) 1 := hz.1
  have h1 : AnalyticAt ℂ (qThetaC P) z := hθ_an z hz0
  have h2 : AnalyticAt ℂ (fun w => qThetaC P (w / t)) z :=
    (hθ_an (z / t) (div_ne_zero hz0 ht)).comp_of_eq
      (analyticAt_id.div analyticAt_const ht) rfl
  have h3 : AnalyticAt ℂ (zeroSideSeries ((P ^ 2 : ℝ) : ℂ) ((P ^ 4 : ℝ) : ℂ) t) z :=
    analyticOnNhd_zeroSideSeries _ _ t ht hp1 z hz1
  exact (h1.meromorphicAt.div h2.meromorphicAt).mul h3.meromorphicAt

end QOU.QBeta.C1Analytic
