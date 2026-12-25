import QOU.Transcendental.Nuclear.PhiBProdStripBound.NormTprodDenFactorLe
import QOU.Transcendental.QCalculus.PhiBProd
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Topology.Algebra.InfiniteSum.Field

/-!
# `PhiBProdStripBound`, step 6 of 7: `norm_phiBProd_le_of_den_lower`

Split from `QOU.Transcendental.Nuclear.PhiBProdStripBound` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 norm_phiBProd_le_of_den_lower
-/

open Complex
open QOU.MathlibExt.PhiBProd
namespace QOU.QBeta.PhiBProdStripBound

/-- **G3 (phiBProd strip bound).** Given a denominator **lower** bound `δ > 0` (the G2
obligation), the ratio `phiBProd = num/den` is bounded on the strip by
`exp(∑' ‖numFactorₖ − 1‖)/δ`. Off the `b`-zero-lattice for the numerator; the `δ`
hypothesis carries the denominator's non-vanishing. -/
theorem norm_phiBProd_le_of_den_lower (b z : ℂ) (hβ : 0 < (b ^ 2).im)
    (hnum_nz : ∀ k, numFactor b z k ≠ 0)
    {δ : ℝ} (hδ : 0 < δ) (hden : δ ≤ ‖∏' k, denFactor b z k‖) :
    ‖phiBProd b z‖ ≤ Real.exp (∑' k, ‖numFactor b z k - 1‖) / δ := by
  rw [phiBProd, norm_div]
  exact div_le_div₀ (by positivity) (norm_tprod_numFactor_le b z hβ hnum_nz) hδ hden

end QOU.QBeta.PhiBProdStripBound
