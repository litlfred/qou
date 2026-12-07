import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.WpRefBetaPos

/-!
# `DilogPartBWP1Refutation`, step 6 of 24: `one_lt_qSeq`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T3 one_lt_qSeq
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- **`1 < q_m`.** -/
theorem one_lt_qSeq (hx0 : 0 < x) (hx1 : x < 1) (m : ℕ) : 1 < qSeq x m := by
  have h := wpRefT_pos hx0 hx1 m
  have : Real.exp 0 < Real.exp (wpRefT x m) := Real.exp_lt_exp.mpr h
  rwa [Real.exp_zero] at this

end QOU.Archimedean
