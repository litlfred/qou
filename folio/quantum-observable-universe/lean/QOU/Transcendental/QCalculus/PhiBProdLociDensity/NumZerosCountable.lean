import QOU.Transcendental.QCalculus.PhiBProdLociDensity.DenFactorZerosCountable

/-!
# `PhiBProdLociDensity`, step 3 of 9: `num_zeros_countable`

Split from `QOU.Transcendental.QCalculus.PhiBProdLociDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdLociDensity.lean`.

Archimedean step: T3 num_zeros_countable
-/

open Complex Set
open QOU.MathlibExt.PhiBProd
open QOU.MathlibExt.FaddeevQuantumDilogarithm
open QOU.QBeta.PhiBProdProductConvergence
open QOU.QBeta.PhiBProdDivisor
namespace QOU.QBeta.PhiBProdLociDensity

/-- The numerator product's zero set is countable (union over `k` of the factor lattices). -/
theorem num_zeros_countable (b : ℂ) (hβ : 0 < (b ^ 2).im) (hb : b ≠ 0) :
    {z : ℂ | (∏' k, numFactor b z k) = 0}.Countable := by
  refine (Set.countable_iUnion (fun k => numFactor_zeros_countable b hb k)).mono ?_
  intro z hz
  simp only [Set.mem_setOf_eq] at hz
  rw [Set.mem_iUnion]
  by_contra hcon
  push_neg at hcon
  exact tprod_numFactor_ne_zero b z hβ (fun k => hcon k) hz

end QOU.QBeta.PhiBProdLociDensity
