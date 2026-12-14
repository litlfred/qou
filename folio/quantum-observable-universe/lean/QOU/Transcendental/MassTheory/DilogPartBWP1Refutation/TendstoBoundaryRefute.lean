import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.TendstoB

/-!
# `DilogPartBWP1Refutation`, step 23 of 24: `tendsto_boundary_refute`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T2 tendsto_boundary_refute
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- **Crux.**  Along the counter-sequence `q_m`, the boundary term converges to `log x`:

    `(q_m − 1)·log(1 − x·q_m^m)  ⟶  log x`.

    Factor `= [m·(q_m−1)]·[log(1−x q_m^m)/m] → L·(−1) = −L = log x`. -/
theorem tendsto_boundary_refute (hx0 : 0 < x) (hx1 : x < 1) :
    Tendsto (fun m : ℕ => (qSeq x m - 1) * Real.log (1 - x * (qSeq x m) ^ m))
      atTop (𝓝 (Real.log x)) := by
  have hAB : Tendsto (fun m : ℕ =>
      ((m : ℝ) * (qSeq x m - 1)) * (Real.log (1 - x * (qSeq x m) ^ m) / (m : ℝ)))
      atTop (𝓝 (wpRefL x * (-1))) := (tendsto_A hx0 hx1).mul (tendsto_B hx0 hx1)
  rw [show wpRefL x * (-1) = Real.log x by rw [log_eq_neg_wpRefL hx0]; ring] at hAB
  refine hAB.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with m hm
  have hm0 : (m : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hm.ne'
  field_simp

end QOU.Archimedean
