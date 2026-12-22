import QOU.Transcendental.Nuclear.PhiBProdStripBound.NormTprodNumFactorLe
import QOU.Transcendental.QCalculus.PhiBProd
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Topology.Algebra.InfiniteSum.Field

/-!
# `PhiBProdStripBound`, step 5 of 7: `norm_tprod_denFactor_le`

Split from `QOU.Transcendental.Nuclear.PhiBProdStripBound` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 norm_tprod_denFactor_le
-/

open Complex
open QOU.MathlibExt.PhiBProd
namespace QOU.QBeta.PhiBProdStripBound

/-- **G1 (denominator upper bound).** Off the dual lattice (all `denFactor` nonzero). -/
theorem norm_tprod_denFactor_le (b z : ℂ) (hβ : 0 < (b ^ 2).im)
    (hnz : ∀ k, denFactor b z k ≠ 0) :
    ‖∏' k, denFactor b z k‖ ≤ Real.exp (∑' k, ‖denFactor b z k - 1‖) := by
  have hg : Summable (fun k => ‖(fun j => denFactor b z j - 1) k‖) := by
    simpa using summable_norm_denFactor_sub_one b z hβ
  have hkey := norm_tprod_one_add_le hg (g := fun k => denFactor b z k - 1)
    (by intro k; simpa [add_sub_cancel] using hnz k)
  simpa [add_sub_cancel] using hkey
end QOU.QBeta.PhiBProdStripBound
