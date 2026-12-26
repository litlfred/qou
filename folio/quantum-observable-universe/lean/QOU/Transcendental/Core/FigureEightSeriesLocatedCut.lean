import QOU.Transcendental.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.ClausenPiThirdConvergesTo
import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.Basic

/-!
# The figure-eight volume series `L(χ₋₃, 2)` and the six-tail sums as located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
Both `dirichletLChiMinus3Two = ∑ (1/(3k+1)² − 1/(3k+2)²)` and every six-tail sum
`sixTail b = ∑ 1/(6k+b)²` have terms bounded by `1/(k+1)²`
(`abs_lChiMinus3Term_le`, `abs_sixTailTerm_le` in `QOU.Core.CutLimit`), so the
inverse-square rate `2/(n+1)` (`convergesTo_tsum_of_abs_le_inv_sq`) gives the
located cuts.

These routes first landed in #11611 and were dropped by an automated module split;
this module restores them.

Archimedean step: T2 figureEightSeries_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.FigureEightSeriesLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.InvSquareSeriesLocatedCut

/-- **`L(χ₋₃, 2)` and every six-tail sum are located cuts, by the rate `2/(n+1)`.** -/
theorem figureEightSeries_convergesTo :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n,
        (1 / ((3 * (k : ℝ) + 1) ^ 2) - 1 / ((3 * (k : ℝ) + 2) ^ 2)))
      QOU.Transcendental.Volumes.dirichletLChiMinus3Two ∧
    ∀ b : ℕ, ConvergesTo (fun n => ∑ k ∈ Finset.range n, 1 / ((6 * (k : ℝ) + b) ^ 2))
      (QOU.Transcendental.Volumes.sixTail b) :=
  ⟨convergesTo_tsum_of_abs_le_inv_sq QOU.Core.CutLimit.abs_lChiMinus3Term_le,
    fun b => convergesTo_tsum_of_abs_le_inv_sq (QOU.Core.CutLimit.abs_sixTailTerm_le b)⟩

end QOU.Transcendental.FigureEightSeriesLocatedCut
