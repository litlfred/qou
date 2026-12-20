import QOU.Transcendental.BraidKnotOctonion.KashaevCSigma.CotSaddleNeZero
import QOU.Transcendental.BraidKnotOctonion.KashaevCSigma

/-!
# `KashaevCSigma`, step 5 of 8: `cSigma_saddle_pow_four`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevCSigma` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cSigma_saddle_pow_four
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- **`c_σ⁴ = 1/3`, with `hc` supplied rather than assumed.**

`OneLoopPrefactorInvariance.c_pow_four_eq_third` is applied here with its `hc`
discharged by `cSigma_sq_mul_abs_cot` — so the chain from the Kashaev sum to
`c_σ = 3^{−1/4}` no longer passes through an assumption. -/
theorem cSigma_saddle_pow_four : cSigma (5 * π / 6) ^ 4 = 1 / 3 := by
  have hpi := Real.pi_pos
  refine OneLoopPrefactorInvariance.c_pow_four_eq_third
    (θ := 5 * π / 6) (c := cSigma (5 * π / 6)) ⟨by linarith, by linarith⟩ ?_ ?_
  · rw [sin_five_pi_div_six]; norm_num
  · exact cSigma_sq_mul_abs_cot cot_saddle_ne_zero

end QOU.Knot.FigureEightVolume
