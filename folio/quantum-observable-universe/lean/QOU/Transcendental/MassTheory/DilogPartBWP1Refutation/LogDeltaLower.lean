import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.TendstoLogWpRefBetaDivM

/-!
# `DilogPartBWP1Refutation`, step 20 of 24: `logDelta_lower`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T3 logDelta_lower
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- Per-step log lower bound `log β_m − β_m ≤ log δ_m` (from `β e^{−β} ≤ 1 − e^{−β}`). -/
theorem logDelta_lower (hx0 : 0 < x) (hx1 : x < 1) (m : ℕ) :
    Real.log (wpRefBeta x m) - wpRefBeta x m ≤ Real.log (1 - x * (qSeq x m) ^ m) := by
  have hβpos : 0 < wpRefBeta x m := wpRefBeta_pos hx0 hx1 m
  have he : (0 : ℝ) < Real.exp (- wpRefBeta x m) := Real.exp_pos _
  rw [endpoint_eq hx0]
  have hprodpos : 0 < wpRefBeta x m * Real.exp (- wpRefBeta x m) := mul_pos hβpos he
  have hkey : (wpRefBeta x m + 1) * Real.exp (- wpRefBeta x m) ≤ 1 := by
    have h := Real.add_one_le_exp (wpRefBeta x m)
    have hmul : (wpRefBeta x m + 1) * Real.exp (- wpRefBeta x m)
        ≤ Real.exp (wpRefBeta x m) * Real.exp (- wpRefBeta x m) :=
      mul_le_mul_of_nonneg_right h he.le
    rwa [← Real.exp_add, add_neg_cancel, Real.exp_zero] at hmul
  have hlb : wpRefBeta x m * Real.exp (- wpRefBeta x m) ≤ 1 - Real.exp (- wpRefBeta x m) := by
    have hexp : (wpRefBeta x m + 1) * Real.exp (- wpRefBeta x m)
        = Real.exp (- wpRefBeta x m) + wpRefBeta x m * Real.exp (- wpRefBeta x m) := by ring
    linarith [hkey, hexp]
  have hlog_lb : Real.log (wpRefBeta x m) - wpRefBeta x m
      = Real.log (wpRefBeta x m * Real.exp (- wpRefBeta x m)) := by
    rw [Real.log_mul (ne_of_gt hβpos) (ne_of_gt he), Real.log_exp]; ring
  rw [hlog_lb]
  exact Real.log_le_log hprodpos hlb

end QOU.Archimedean
