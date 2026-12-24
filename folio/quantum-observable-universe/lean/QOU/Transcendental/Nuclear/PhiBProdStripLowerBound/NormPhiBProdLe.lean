import QOU.Transcendental.Nuclear.PhiBProdStripLowerBound.NormTprodDenFactorGe
import QOU.Transcendental.Nuclear.PhiBProdStripBound
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Topology.Algebra.InfiniteSum.Field

/-!
# `PhiBProdStripLowerBound`, step 4 of 4: `norm_phiBProd_le`

Split from `QOU.Transcendental.Nuclear.PhiBProdStripLowerBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_phiBProd_le
-/


open Complex
open QOU.MathlibExt.PhiBProd
open QOU.QBeta.PhiBProdStripBound

namespace QOU.QBeta.PhiBProdStripLowerBound


/-- **G3 (unconditional `phiBProd` strip bound).** In the deep-strip regime (numerator off
its zero lattice, denominator factors `< 1` in norm), `phiBProd = num/den` obeys the explicit
two-sided-product strip bound with **no carried `δ`** — the denominator lower bound G2
supplies it. -/
theorem norm_phiBProd_le (b z : ℂ) (hβ : 0 < (b ^ 2).im)
    (hnum_nz : ∀ k, numFactor b z k ≠ 0)
    (hden_small : ∀ k, ‖denFactor b z k - 1‖ < 1) :
    ‖phiBProd b z‖
      ≤ Real.exp (∑' k, ‖numFactor b z k - 1‖)
        / Real.exp (∑' k, Real.log (1 - ‖denFactor b z k - 1‖)) := by
  exact norm_phiBProd_le_of_den_lower b z hβ hnum_nz (Real.exp_pos _)
    (norm_tprod_denFactor_ge b z hβ hden_small)


end QOU.QBeta.PhiBProdStripLowerBound
