import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.QThetaCFeP

/-!
# `C1ConnectionAnalyticDischarge`, step 18 of 33: `qThetaC_char_step`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 qThetaC_char_step
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Character shift `qThetaC P (P² z) / qThetaC P (P² z / t) = t * (qThetaC P z / qThetaC P (z / t))`. -/
theorem qThetaC_char_step {P : ℝ} (hP : 1 < P) {t z : ℂ} (ht : t ≠ 0) (hz : z ≠ 0)
    (hθ : qThetaC P (z / t) ≠ 0) :
    qThetaC P (((P ^ 2 : ℝ) : ℂ) * z) / qThetaC P ((((P ^ 2 : ℝ) : ℂ) * z) / t) =
      t * (qThetaC P z / qThetaC P (z / t)) := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  have hd : (((P ^ 2 : ℝ) : ℂ) * z) / t = ((P ^ 2 : ℝ) : ℂ) * (z / t) := mul_div_assoc _ _ _
  rw [hd, qThetaC_fe_p hP0 hz, qThetaC_fe_p hP0 (div_ne_zero hz ht)]
  field_simp

end QOU.QBeta.C1Analytic
