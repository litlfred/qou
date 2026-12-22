import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.MeromorphicOnC1InfSol

/-!
# `C1ConnectionAnalyticDischarge`, step 17 of 33: `qThetaC_fe_p`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 qThetaC_fe_p
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Functional equation of `qThetaC` written with `((P ^ 2 : ℝ) : ℂ)` multiplier. -/
lemma qThetaC_fe_p {P : ℝ} (hP0 : 0 < P) {w : ℂ} (hw : w ≠ 0) :
    qThetaC P (((P ^ 2 : ℝ) : ℂ) * w) = w * qThetaC P w := by
  rw [Complex.ofReal_pow]
  exact qThetaC_functional_equation P hP0 w hw

end QOU.QBeta.C1Analytic
