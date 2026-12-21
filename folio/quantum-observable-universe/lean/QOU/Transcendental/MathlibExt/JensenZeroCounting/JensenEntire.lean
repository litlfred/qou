import QOU.Transcendental.MathlibExt.JensenZeroCounting
import Mathlib.Analysis.Complex.JensenFormula
import Mathlib.Analysis.Complex.ValueDistribution.CountingFunction
import Mathlib.Analysis.SpecialFunctions.Integrability.LogMeromorphic

/-!
# `JensenZeroCounting`, step 2 of 5: `jensen_entire`

Split from `QOU.Transcendental.MathlibExt.JensenZeroCounting` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 jensen_entire
-/


open Real Metric Set Function

namespace JensenZeroCounting


/-- **Jensen's formula, classical form, for entire functions.** For `f` entire with
`f 0 ≠ 0` and `R ≠ 0`, summing over the zeros `u` of `f` in `closedBall 0 |R|`
weighted by their order:
`∑ᶠ u, ord_u f · log (R · ‖u‖⁻¹) = circleAverage (log ‖f‖) 0 R − log ‖f 0‖`. -/
theorem jensen_entire {f : ℂ → ℂ} (hf : Differentiable ℂ f) (hf0 : f 0 ≠ 0) {R : ℝ}
    (hR : R ≠ 0) :
    ∑ᶠ u, (MeromorphicOn.divisor f (closedBall 0 |R|) u : ℝ) * log (R * ‖u‖⁻¹)
      = circleAverage (log ‖f ·‖) 0 R - log ‖f 0‖ := by
  have han : AnalyticOnNhd ℂ f (closedBall 0 |R|) := fun z _ => hf.analyticAt z
  have hmero : MeromorphicOn f (closedBall 0 |R|) := han.meromorphicOn
  have h0mem : (0 : ℂ) ∈ closedBall (0 : ℂ) |R| := by simp
  have hd0 := divisor_eq_zero_of_ne_zero han h0mem hf0
  have htc : meromorphicTrailingCoeffAt f 0 = f 0 :=
    (hf.analyticAt 0).meromorphicTrailingCoeffAt_of_ne_zero hf0
  rw [MeromorphicOn.circleAverage_log_norm hR hmero, hd0, htc]
  simp


end JensenZeroCounting
