import QOU.Transcendental.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.ClausenPiThirdConvergesTo
import QOU.Transcendental.MathlibExt.Polylog.Clausen
import QOU.Transcendental.MathlibExt.Polylog.Clausen.SummableClausenTwo
import QOU.Transcendental.MathlibExt.Polylog.Clausen.Cl2PiDivTwoEqCatalanSeries
/-!
# The Polylog Clausen function `clausenTwo θ = ∑ sin(nθ)/n²` as a located cut

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
`Polylog.Clausen.clausenTwo_eq_Cl_2` identifies `clausenTwo` with the corpus
`Cl_2`, whose partial sums converge at the inverse-square rate `2/(n+1)`
(`Cl_2_convergesTo`).

Archimedean step: T2 clausenTwo_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.ClausenTwoLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.InvSquareSeriesLocatedCut

/-- **`clausenTwo θ` is a located cut, by the rate `2/(n+1)`, for every `θ`.** -/
theorem clausenTwo_convergesTo (θ : ℝ) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, Real.sin ((k + 1) * θ) / ((k : ℝ) + 1) ^ 2)
      (Polylog.Clausen.clausenTwo θ) := by
  rw [Polylog.Clausen.clausenTwo_eq_Cl_2]
  exact Cl_2_convergesTo θ

end QOU.Transcendental.ClausenTwoLocatedCut
