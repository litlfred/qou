import QOU.Transcendental.MathlibExt.JensenZeroCounting.LogCountingZeroEq
import Mathlib.Analysis.Complex.JensenFormula
import Mathlib.Analysis.Complex.ValueDistribution.CountingFunction
import Mathlib.Analysis.SpecialFunctions.Integrability.LogMeromorphic

/-!
# `JensenZeroCounting`, step 4 of 5: `jensen_entire_le`

Split from `QOU.Transcendental.MathlibExt.JensenZeroCounting` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 jensen_entire_le
-/


open Real Metric Set Function

namespace JensenZeroCounting


/-- **Jensen's inequality.** If `‖f z‖ ≤ M` on `‖z‖ = |R|` with `1 ≤ M`, then
`N(R) ≤ log M − log ‖f 0‖`. (`1 ≤ M` absorbs Mathlib's convention `log 0 = 0` at
zeros of `f` on the circle.) -/
theorem jensen_entire_le {f : ℂ → ℂ} (hf : Differentiable ℂ f) (hf0 : f 0 ≠ 0) {R M : ℝ}
    (hR : R ≠ 0) (hM : 1 ≤ M) (hbound : ∀ z ∈ sphere (0 : ℂ) |R|, ‖f z‖ ≤ M) :
    ∑ᶠ u, (MeromorphicOn.divisor f (closedBall 0 |R|) u : ℝ) * log (R * ‖u‖⁻¹)
      ≤ log M - log ‖f 0‖ := by
  rw [jensen_entire hf hf0 hR]
  have hint : CircleIntegrable (log ‖f ·‖) 0 R :=
    circleIntegrable_log_norm_meromorphicOn (fun z _ => (hf.analyticAt z).meromorphicAt)
  have hle : circleAverage (log ‖f ·‖) 0 R ≤ log M := by
    refine circleAverage_mono_on_of_le_circle hint fun z hz => ?_
    by_cases hz0 : f z = 0
    · simp [hz0, log_nonneg hM]
    · exact log_le_log (norm_pos_iff.mpr hz0) (hbound z hz)
  linarith


end JensenZeroCounting
