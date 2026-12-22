import QOU.Transcendental.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.ClausenPiThirdConvergesTo
import QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence
import QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence.Cl3DiffEqSqrt5L3Chi5

/-!
# The cosine Clausen series `∑ cos((n+1)θ)/(n+1)³` as a located cut

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
Each term is at most `1/(n+1)³ ≤ 1/(n+1)²`, so the inverse-square rate
`2/(n+1)` (`convergesTo_tsum_of_abs_le_inv_sq`) gives the located cut.

Archimedean step: T2 clausenCos3_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.ClausenCos3LocatedCut

open QOU.Core.CutLimit QOU.Transcendental.InvSquareSeriesLocatedCut

/-- **`clausenCos3 θ` is a located cut, by the rate `2/(n+1)`, for every `θ`.** -/
theorem clausenCos3_convergesTo (θ : ℝ) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, Real.cos ((k + 1 : ℝ) * θ) / ((k : ℝ) + 1) ^ 3)
      (QOU.BraidKnot.Cl3Zeta5PslqIndependence.clausenCos3 θ) := by
  refine convergesTo_tsum_of_abs_le_inv_sq fun k => ?_
  have hk1 : (1 : ℝ) ≤ (k : ℝ) + 1 := by linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
  rw [abs_div, abs_of_pos (show (0 : ℝ) < ((k : ℝ) + 1) ^ 3 by positivity)]
  calc |Real.cos ((k + 1 : ℝ) * θ)| / ((k : ℝ) + 1) ^ 3
      ≤ 1 / ((k : ℝ) + 1) ^ 3 := by
        gcongr; exact Real.abs_cos_le_one _
    _ ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
        apply one_div_le_one_div_of_le (by positivity)
        exact pow_le_pow_right₀ hk1 (by norm_num)

end QOU.Transcendental.ClausenCos3LocatedCut
