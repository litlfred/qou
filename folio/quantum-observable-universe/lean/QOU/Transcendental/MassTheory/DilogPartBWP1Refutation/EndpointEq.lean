import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.TendstoWpRefBetaZero

/-!
# `DilogPartBWP1Refutation`, step 11 of 24: `endpoint_eq`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T3 endpoint_eq
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- **Endpoint identity** `x·q_m^m = exp(−β_m)`.  Pure algebra: `q_m^m = exp(m·t_m)`,
    `x = exp(log x) = exp(−L)`, and `−L + m·t_m = −β_m`. -/
theorem endpoint_eq (hx0 : 0 < x) (m : ℕ) :
    x * (qSeq x m) ^ m = Real.exp (- wpRefBeta x m) := by
  have hlog : Real.log x + (m : ℝ) * wpRefT x m = - wpRefBeta x m := by
    rw [log_eq_neg_wpRefL hx0]
    unfold wpRefT wpRefBeta wpRefL
    have hd : (m : ℝ) + Real.exp (-(m : ℝ)) ≠ 0 := ne_of_gt (wpRef_denom_pos m)
    field_simp
    ring
  unfold qSeq
  rw [← Real.exp_nat_mul]
  nth_rewrite 1 [show x = Real.exp (Real.log x) from (Real.exp_log hx0).symm]
  rw [← Real.exp_add, hlog]

end QOU.Archimedean
