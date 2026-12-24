import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.C1EntryHolomorphicDeckSymm

/-!
# `C1ConnectionAnalyticDischarge`, step 27 of 33: `deriv_qThetaC_neg_one_ne_zero`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 deriv_qThetaC_neg_one_ne_zero
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Non-vanishing derivative `deriv (qThetaC P) (-1) ≠ 0` from simple order `1` at `-1`. -/
theorem deriv_qThetaC_neg_one_ne_zero {P : ℝ} (hP : 1 < P) :
    deriv (qThetaC P) (-1) ≠ 0 := by
  have hord := qThetaC_analyticOrderAt_neg_zpow P hP 0
  simp only [mul_zero, zpow_zero, Complex.ofReal_one] at hord
  have han : AnalyticAt ℂ (qThetaC P) (-1) :=
    (differentiableOn_qThetaC P hP).analyticOnNhd isOpen_compl_singleton (-1) (by norm_num)
  have hord_nat : analyticOrderAt (qThetaC P) (-1) = ((1 : ℕ) : ℕ∞) := by simpa using hord
  obtain ⟨g, hg_an, hg_ne, hfeq⟩ := (han.analyticOrderAt_eq_natCast).mp hord_nat
  have hev : qThetaC P =ᶠ[𝓝 (-1)] fun z => (z - (-1)) * g z := by
    filter_upwards [hfeq] with z hz
    simpa [pow_one, smul_eq_mul] using hz
  have hd : HasDerivAt (fun z : ℂ => (z - (-1)) * g z)
      (1 * g (-1) + ((-1 : ℂ) - (-1)) * deriv g (-1)) (-1) :=
    ((hasDerivAt_id (-1)).sub_const (-1)).mul hg_an.differentiableAt.hasDerivAt
  rw [hev.deriv_eq, hd.deriv]
  simpa using hg_ne

end QOU.QBeta.C1Analytic
