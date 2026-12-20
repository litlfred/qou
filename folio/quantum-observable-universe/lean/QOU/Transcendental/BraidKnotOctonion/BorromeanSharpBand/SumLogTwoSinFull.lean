import QOU.Core.SharpBandPeaks
import QOU.Core.BorromeanSharpBandAlg
import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.TendstoLogBorromeanKashaevVol
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `BorromeanSharpBand`, step 1 of 26: `sum_log_two_sin_full`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 sum_log_two_sin_full
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 1 — exact identities -/

/-- `Σ_{j=1}^{N−1} log(2 sin(jπ/N)) = log N`. -/
theorem sum_log_two_sin_full {N : ℕ} (hN : 2 ≤ N) :
    ∑ j ∈ Finset.Icc 1 (N - 1), Real.log (2 * Real.sin ((j : ℝ) * (π / N)))
      = Real.log N := by
  have hfull := MathlibExt.prod_two_sin_pi_div N (by omega)
  rw [← Real.log_prod]
  · congr 1
    refine Eq.trans ?_ hfull
    rw [show Finset.Icc 1 (N - 1) = Finset.Ico 1 N by
      ext j; simp only [Finset.mem_Icc, Finset.mem_Ico]; omega]
    refine Finset.prod_congr rfl fun j _ => ?_
    rw [mul_div_assoc]
  · intro j hj
    obtain ⟨hj1, hj2⟩ := Finset.mem_Icc.mp hj
    exact (mul_pos two_pos (sin_grid_pos (N := N) (j := j) hj1 hj2)).ne'

end QOU.Knot.FigureEightVolume
