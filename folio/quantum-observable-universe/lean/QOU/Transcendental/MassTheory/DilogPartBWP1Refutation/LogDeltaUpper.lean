import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.LogDeltaLower

/-!
# `DilogPartBWP1Refutation`, step 21 of 24: `logDelta_upper`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T3 logDelta_upper
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- Per-step log upper bound `log δ_m ≤ log β_m` (from `1 − e^{−β} ≤ β`). -/
theorem logDelta_upper (hx0 : 0 < x) (hx1 : x < 1) (m : ℕ) :
    Real.log (1 - x * (qSeq x m) ^ m) ≤ Real.log (wpRefBeta x m) := by
  have hβpos : 0 < wpRefBeta x m := wpRefBeta_pos hx0 hx1 m
  have he : (0 : ℝ) < Real.exp (- wpRefBeta x m) := Real.exp_pos _
  rw [endpoint_eq hx0]
  have hδpos : 0 < 1 - Real.exp (- wpRefBeta x m) := by
    have hlt : Real.exp (- wpRefBeta x m) < 1 := by
      have h := Real.exp_lt_exp.mpr (show - wpRefBeta x m < 0 by linarith)
      rwa [Real.exp_zero] at h
    linarith
  have hub : 1 - Real.exp (- wpRefBeta x m) ≤ wpRefBeta x m := by
    have := Real.add_one_le_exp (- wpRefBeta x m); linarith
  exact Real.log_le_log hδpos hub

end QOU.Archimedean
