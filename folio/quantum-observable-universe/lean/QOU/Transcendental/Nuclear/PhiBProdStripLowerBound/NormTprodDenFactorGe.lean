import QOU.Transcendental.Nuclear.PhiBProdStripLowerBound.SummableNormDenFactorSubOne
import QOU.Transcendental.Nuclear.PhiBProdStripBound
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Topology.Algebra.InfiniteSum.Field

/-!
# `PhiBProdStripLowerBound`, step 3 of 4: `norm_tprod_denFactor_ge`

Split from `QOU.Transcendental.Nuclear.PhiBProdStripLowerBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_tprod_denFactor_ge
-/


open Complex
open QOU.MathlibExt.PhiBProd
open QOU.QBeta.PhiBProdStripBound

namespace QOU.QBeta.PhiBProdStripLowerBound


/-- **G2 (denominator lower bound).** In the deep-strip regime where every
`‖denFactorₖ − 1‖ < 1`, the denominator product is bounded below by
`exp(∑' log(1 − ‖denFactorₖ − 1‖)) > 0`. -/
theorem norm_tprod_denFactor_ge (b z : ℂ) (hβ : 0 < (b ^ 2).im)
    (hsmall : ∀ k, ‖denFactor b z k - 1‖ < 1) :
    Real.exp (∑' k, Real.log (1 - ‖denFactor b z k - 1‖)) ≤ ‖∏' k, denFactor b z k‖ := by
  have hg : Summable (fun k => ‖(fun j => denFactor b z j - 1) k‖) := by
    simpa using summable_norm_denFactor_sub_one b z hβ
  have hkey := norm_tprod_one_add_ge hg (g := fun k => denFactor b z k - 1)
    (by simpa using hsmall)
  simpa [add_sub_cancel] using hkey


end QOU.QBeta.PhiBProdStripLowerBound
