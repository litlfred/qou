import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge

/-!
# `C1ConnectionAnalyticDischarge`, step 30 of 33: `c1ZeroSol_satisfiesRamifiedC1`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 c1ZeroSol_satisfiesRamifiedC1
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- **`c1ZeroSol` satisfies the ramified C1 operator (`qou-c1ln` Row 4b).** -/
theorem c1ZeroSol_satisfiesRamifiedC1 {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5) {t z : ℂ}
    (ht : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = 0)
    (hz0 : z ≠ 0) (hz : ‖z‖ < (P ^ 2)⁻¹ ^ 2) (hθ : qThetaC P (z / t) ≠ 0) :
    SatisfiesRamifiedC1At ((P ^ 2 : ℝ) : ℂ) (c1ZeroSol P t) z := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  obtain ⟨-, -, htnorm⟩ := zeroSideIndicial_root_structure hq1 hP5 ht
  have ht_ne : t ≠ 0 := by intro h0; rw [h0, norm_zero] at htnorm; nlinarith
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp_ne : p ≠ 0 := by
    rw [hpdef]; exact_mod_cast (pow_pos hP0 2).ne'
  have hpz0 : p * z ≠ 0 := mul_ne_zero hp_ne hz0
  have hθ1 : qThetaC P ((p * z) / t) ≠ 0 := by
    rw [mul_div_assoc, hpdef, qThetaC_fe_p hP0 (div_ne_zero hz0 ht_ne)]
    exact mul_ne_zero (div_ne_zero hz0 ht_ne) hθ
  have hc1 := qThetaC_char_step hP1 ht_ne hz0 hθ
  have hc2 := qThetaC_char_step hP1 ht_ne hpz0 hθ1
  unfold SatisfiesRamifiedC1At c1ZeroSol
  rw [hc2, hc1]
  have hbr := zeroSideSeries_bracket_eq_zero hP1 hP5 ht hz
  have hp2z : p * (p * z) = p ^ 2 * z := by ring
  rw [hp2z]
  linear_combination (qThetaC P z / qThetaC P (z / t)) * hbr

end QOU.QBeta.C1Analytic
