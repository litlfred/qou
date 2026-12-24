import QOU.Transcendental.BraidKnotOctonion.KashaevCSigma.AbsCotSaddleDivTwo
import QOU.Transcendental.BraidKnotOctonion.KashaevCSigma

/-!
# `KashaevCSigma`, step 8 of 8: `cSigma_pow_four_mul_sq_abs_cot_div_two`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevCSigma` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cSigma_pow_four_mul_sq_abs_cot_div_two
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- **Fourth-power reciprocity between the saddle constant and target torsion (`qou-vdvE`).**
Combining `cSigma_saddle_pow_four` (`c_σ(5π/6)⁴ = 1/3`) with the square of
`abs_cot_saddle_div_two` (`(|cot(5π/6)|/2)² = 3/4`) shows that their product
equals `1/4`. -/
theorem cSigma_pow_four_mul_sq_abs_cot_div_two :
    cSigma (5 * π / 6) ^ 4 * (|Real.cos (5 * π / 6) / Real.sin (5 * π / 6)| / 2) ^ 2 = 1 / 4 := by
  rw [cSigma_saddle_pow_four, abs_cot_saddle_div_two, div_pow, Real.sq_sqrt (by norm_num)]
  norm_num

end QOU.Knot.FigureEightVolume
