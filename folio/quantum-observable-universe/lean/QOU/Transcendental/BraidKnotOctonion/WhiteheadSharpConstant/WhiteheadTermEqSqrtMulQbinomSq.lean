import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant.LogWhiteheadDenEq
import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.TendstoLogWhiteheadKashaevVol
import QOU.Transcendental.MathlibExt.RootsOfUnityProduct

/-!
# `WhiteheadSharpConstant`, step 4 of 5: `whiteheadTerm_eq_sqrt_mul_qbinom_sq`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `WhiteheadSharpConstant.lean`, which holds step 1.

Archimedean step: T3 whiteheadTerm_eq_sqrt_mul_qbinom_sq
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **Exact `U_q(su₂)` form of the Whitehead term.** For `N = 2M + 1`,
`S_{M,k} = √N · [k+M choose M]_q²` at `q = e^{iπ/N}`, so
`P_M = √N · Σ_{k=0}^{M} [k+M choose M]_q²`. -/
theorem whiteheadTerm_eq_sqrt_mul_qbinom_sq (M k : ℕ) :
    whiteheadTerm (2 * M + 1) M k
      = Real.sqrt ((2 * M + 1 : ℕ) : ℝ) * whiteheadQBinom (2 * M + 1) M k ^ 2 := by
  have hD := whiteheadDen_eq_sqrt M
  unfold whiteheadTerm whiteheadNum whiteheadQBinom
  rw [Finset.prod_pow, hD]
  set P := ∏ j ∈ Finset.Icc (k + 1) (k + M), (2 * Real.sin ((j : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))))
  set r := Real.sqrt ((2 * M + 1 : ℕ) : ℝ) with hr
  have hrpos : 0 < r := Real.sqrt_pos.mpr (by positivity)
  field_simp

end QOU.Knot.FigureEightVolume
