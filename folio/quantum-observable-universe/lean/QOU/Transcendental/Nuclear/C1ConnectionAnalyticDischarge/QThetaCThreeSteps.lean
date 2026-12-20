import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.DerivQThetaCNegOneNeZero

/-!
# `C1ConnectionAnalyticDischarge`, step 28 of 33: `qThetaC_three_steps`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 qThetaC_three_steps
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Closed-form theta cross-ratio
`χ_closed(P, α, z) = θ_P(z/α) θ_P(-z/ᾱ) / (θ_P(-z/α) θ_P(z/ᾱ))`. -/
noncomputable def c1ChiClosedForm (P : ℝ) (α z : ℂ) : ℂ :=
  (qThetaC P (z / α) * qThetaC P (-z / (starRingEnd ℂ) α)) /
    (qThetaC P (-z / α) * qThetaC P (z / (starRingEnd ℂ) α))

/-- Three-step `qThetaC` functional identity `θ_P(P⁶ w) = P⁶ w³ θ_P(w)`. -/
theorem qThetaC_three_steps {P : ℝ} (hP : 1 < P) {w : ℂ} (hw : w ≠ 0) :
    qThetaC P ((((P ^ 2 : ℝ) : ℂ)) ^ 3 * w) =
      (((P ^ 2 : ℝ) : ℂ)) ^ 3 * w ^ 3 * qThetaC P w := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp_ne : p ≠ 0 := by
    rw [hpdef]; exact_mod_cast (pow_pos hP0 2).ne'
  have h1 : qThetaC P (p * w) = w * qThetaC P w := by rw [hpdef]; exact qThetaC_fe_p hP0 hw
  have h2 : qThetaC P (p * (p * w)) = p * w ^ 2 * qThetaC P w := by
    have he2 : qThetaC P (p * (p * w)) = (p * w) * qThetaC P (p * w) := by
      rw [hpdef]; exact qThetaC_fe_p hP0 (mul_ne_zero hp_ne hw)
    rw [he2, h1]; ring
  have h3 : p ^ 3 * w = p * (p * (p * w)) := by ring
  have he3 : qThetaC P (p * (p * (p * w))) = (p * (p * w)) * qThetaC P (p * (p * w)) := by
    nth_rewrite 1 [hpdef]
    exact qThetaC_fe_p hP0 (mul_ne_zero hp_ne (mul_ne_zero hp_ne hw))
  rw [h3, he3, h2]
  ring

end QOU.QBeta.C1Analytic
