import QOU.Transcendental.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.ClausenPiThirdConvergesTo
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier

/-!
# Catalan's constant `G = ∑ (−1)^k/(2k+1)²` (hyperbolic-volume copy) as a located cut

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
Each term `(−1)^k/(2k+1)²` has absolute value at most `1/(k+1)²`
(`abs_catalanTerm_le`), so the inverse-square rate `2/(n+1)`
(`convergesTo_tsum_of_abs_le_inv_sq`) gives the located cut.

Archimedean step: T2 catalan_G_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.HyperbolicCatalanLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.InvSquareSeriesLocatedCut

/-- **`catalan_G` is a located cut, by the rate `2/(n+1)`.** -/
theorem catalan_G_convergesTo :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, ((-1 : ℝ) ^ k) / ((2 * k + 1 : ℝ) ^ 2))
      QOU.Archimedean.catalan_G :=
  convergesTo_tsum_of_abs_le_inv_sq fun k => by
    have hk1 : (1 : ℝ) ≤ (k : ℝ) + 1 := by linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
    rw [abs_div, abs_pow, abs_neg, abs_one, one_pow,
      abs_of_pos (show (0 : ℝ) < (2 * k + 1 : ℝ) ^ 2 by positivity)]
    exact one_div_le_one_div_of_le (by positivity)
      (pow_le_pow_left₀ (by positivity) (by linarith) 2)

end QOU.Transcendental.HyperbolicCatalanLocatedCut
