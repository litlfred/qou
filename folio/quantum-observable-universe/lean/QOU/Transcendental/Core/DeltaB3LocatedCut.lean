import QOU.Transcendental.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.ClausenPiThirdConvergesTo
import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent
import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent.DeltaB3Summable

/-!
# The two-loop series `δB₃(q)` as a located cut

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
For `q ≥ 1` each term of `δB₃(q) = ∑ (1 − q^{−2(n+1)})/(n+1)³` lies in
`[0, 1/(n+1)³] ⊆ [0, 1/(n+1)²]`, so the inverse-square rate `2/(n+1)` gives the
located cut.

Archimedean step: T2 deltaB3_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.DeltaB3LocatedCut

open QOU.Core.CutLimit QOU.Transcendental.InvSquareSeriesLocatedCut

/-- **`δB₃(q)` is a located cut for `q ≥ 1`, by the rate `2/(n+1)`.** -/
theorem deltaB3_convergesTo {q : ℝ} (hq : 1 ≤ q) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n,
        (1 - (q ^ 2)⁻¹ ^ (k + 1)) / ((k + 1 : ℕ) : ℝ) ^ 3)
      (QOU.Archimedean.AlphaEmFormCConditionalContent.deltaB3 q) := by
  refine convergesTo_tsum_of_abs_le_inv_sq fun k => ?_
  rw [abs_of_nonneg
    (QOU.Archimedean.AlphaEmFormCConditionalContent.deltaB3_term_nonneg hq k)]
  have hk1 : (1 : ℝ) ≤ (k : ℝ) + 1 := by linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
  have h0 : 0 ≤ (q ^ 2)⁻¹ ^ (k + 1) := by positivity
  push_cast
  calc (1 - (q ^ 2)⁻¹ ^ (k + 1)) / ((k : ℝ) + 1) ^ 3
      ≤ 1 / ((k : ℝ) + 1) ^ 3 := by gcongr; linarith
    _ ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
        apply one_div_le_one_div_of_le (by positivity)
        exact pow_le_pow_right₀ hk1 (by norm_num)

end QOU.Transcendental.DeltaB3LocatedCut
