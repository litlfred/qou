import QOU.Transcendental.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.ClausenPiThirdConvergesTo
import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn
import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.SummableZetaR
import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.LobEqHorn
/-!
# The real zeta values `zetaR s = ∑ 1/k^s` (`s ≥ 2`) as located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
For `s ≥ 2`, `zetaR s = ∑_{k≥0} 1/(k+1)^s` (`hasSum_zetaR_succ`) and each term is at
most `1/(k+1)²`, so the inverse-square rate `2/(n+1)`
(`convergesTo_tsum_of_abs_le_inv_sq`) gives the located cut.

Archimedean step: T2 zetaR_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.ZetaRLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.InvSquareSeriesLocatedCut

/-- **`zetaR s` is a located cut for `s ≥ 2`, by the rate `2/(n+1)`.** -/
theorem zetaR_convergesTo {s : ℕ} (hs : 2 ≤ s) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, 1 / ((k : ℝ) + 1) ^ s)
      (Polylog.ClausenHorn.zetaR s) := by
  rw [← (Polylog.ClausenHorn.hasSum_zetaR_succ (by omega : 1 < s)).tsum_eq]
  refine convergesTo_tsum_of_abs_le_inv_sq fun k => ?_
  have hk1 : (1 : ℝ) ≤ (k : ℝ) + 1 := by linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
  rw [abs_of_pos (by positivity)]
  exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ hk1 hs)

end QOU.Transcendental.ZetaRLocatedCut
