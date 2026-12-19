import QOU.Core.SharpBandPeaks
import QOU.Core.WhiteheadBandAlgebra
import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant
import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant.WhiteheadKashaevEqSqrtMulSumQbinomSq
import QOU.Transcendental.BraidKnotOctonion.KashaevPeakValue
import QOU.Transcendental.MathlibExt.GaussianSumBounds
import QOU.Transcendental.MathlibExt.GaussianSumBounds.HalfSqrtSubTailLeSumExpNegMulSq
/-!
# `WhiteheadSharpBand`, step 1 of 24: `log_whiteheadTerm_eq_kashaev`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 log_whiteheadTerm_eq_kashaev
-/

namespace QOU.Knot.FigureEightVolume

open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 1 — the term pin: `log S_{M,k}` through two Kashaev terms -/

/-- The main part of `log g_k` (`log_kashaevProd_asymptotic`):
`−(2N/π)Λ(kπ/N) + log(2N sin(kπ/N)) + (π/6N) cot(kπ/N)`. -/
noncomputable def kashaevTermMain (N k : ℕ) : ℝ :=
  -(2 * (N : ℝ) / π) * Lob ((k : ℝ) * π / N)
    + Real.log (2 * N * Real.sin ((k : ℝ) * π / N))
    + (π / (6 * N)) * (Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N))

/-- The explicit `O(1/N²)` error of `log_kashaevProd_asymptotic`. -/
noncomputable def kashaevTermErr (N k : ℕ) : ℝ :=
  2 * (1 / (144 * (k : ℝ) ^ 2) + 7 / 12 * (π / N) ^ 2
       + (π / N) ^ 2 / (12 * Real.sin ((k : ℝ) * π / N) ^ 2))

/-- `log S_{M,k} = log g_{k+M} − log g_k − ½ log N` exactly (`N = 2M+1`): the
numerator window is a ratio of Kashaev products and the denominator is `√N`. -/
theorem log_whiteheadTerm_eq_kashaev {M k : ℕ} (hk : k ≤ M) :
    Real.log (whiteheadTerm (2 * M + 1) M k)
      = Real.log (kashaevProd (2 * M + 1) (k + M))
        - Real.log (kashaevProd (2 * M + 1) k)
        - Real.log ((2 * M + 1 : ℕ) : ℝ) / 2 := by
  rw [log_whiteheadTerm (by omega), log_kashaevProd (by omega), log_kashaevProd (by omega)]
  have hden : ∑ j ∈ Finset.Icc 1 M, Real.log (2 * Real.sin ((j : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))))
      = Real.log (whiteheadDen (2 * M + 1) M) := by
    unfold whiteheadDen
    rw [Real.log_prod]
    intro j hj
    obtain ⟨hj1, hj2⟩ := Finset.mem_Icc.mp hj
    have := sin_grid_pos (N := 2 * M + 1) (j := j) hj1 (by omega)
    exact (mul_pos two_pos this).ne'
  rw [hden, log_whiteheadDen_eq]
  ring

end QOU.Knot.FigureEightVolume
