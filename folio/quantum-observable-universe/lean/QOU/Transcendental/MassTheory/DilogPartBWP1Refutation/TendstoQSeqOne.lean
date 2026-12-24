import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.TendstoWpRefTZero

/-!
# `DilogPartBWP1Refutation`, step 9 of 24: `tendsto_qSeq_one`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T2 tendsto_qSeq_one
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- `q_m → 1`. -/
theorem tendsto_qSeq_one (hx0 : 0 < x) : Tendsto (qSeq x) atTop (𝓝 1) := by
  unfold qSeq
  have h := (Real.continuous_exp.tendsto 0).comp (tendsto_wpRefT_zero hx0)
  rwa [Real.exp_zero] at h

end QOU.Archimedean
