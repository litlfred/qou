import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.TendstoA

/-!
# `DilogPartBWP1Refutation`, step 15 of 24: `log_wpRefBeta_eq`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T3 log_wpRefBeta_eq
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- `log β_m = log L − m − log(m+e^{−m})`. -/
theorem log_wpRefBeta_eq (hx0 : 0 < x) (hx1 : x < 1) (m : ℕ) :
    Real.log (wpRefBeta x m)
      = Real.log (wpRefL x) - (m : ℝ) - Real.log ((m : ℝ) + Real.exp (-(m : ℝ))) := by
  unfold wpRefBeta
  have hL : (0 : ℝ) < wpRefL x := wpRefL_pos hx0 hx1
  have he : (0 : ℝ) < Real.exp (-(m : ℝ)) := Real.exp_pos _
  have hd : (0 : ℝ) < (m : ℝ) + Real.exp (-(m : ℝ)) := wpRef_denom_pos m
  rw [Real.log_div (by positivity) (ne_of_gt hd),
      Real.log_mul (ne_of_gt hL) (ne_of_gt he), Real.log_exp]
  ring

end QOU.Archimedean
