import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant.WhiteheadTermEqSqrtMulQbinomSq
import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.TendstoLogWhiteheadKashaevVol
import QOU.Transcendental.MathlibExt.RootsOfUnityProduct

/-!
# `WhiteheadSharpConstant`, step 5 of 5: `whiteheadKashaev_eq_sqrt_mul_sum_qbinom_sq`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `WhiteheadSharpConstant.lean`, which holds step 1.

Archimedean step: T3 whiteheadKashaev_eq_sqrt_mul_sum_qbinom_sq
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The Whitehead-chain sum in `U_q(su₂)` form:
`P_M = √N · Σ_{k=0}^{M} [k+M choose M]_q²`, `N = 2M + 1`. -/
theorem whiteheadKashaev_eq_sqrt_mul_sum_qbinom_sq (M : ℕ) :
    whiteheadKashaev (2 * M + 1) M
      = Real.sqrt ((2 * M + 1 : ℕ) : ℝ)
        * ∑ k ∈ Finset.range (M + 1), whiteheadQBinom (2 * M + 1) M k ^ 2 := by
  unfold whiteheadKashaev
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun k _ => whiteheadTerm_eq_sqrt_mul_qbinom_sq M k

end QOU.Knot.FigureEightVolume
