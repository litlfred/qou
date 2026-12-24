import QOU.Transcendental.QCalculus.PhiBProdLociDensity.NumZerosCountable

/-!
# `PhiBProdLociDensity`, step 4 of 9: `den_zeros_countable`

Split from `QOU.Transcendental.QCalculus.PhiBProdLociDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdLociDensity.lean`.

Archimedean step: T3 den_zeros_countable
-/

open Complex Set
open QOU.MathlibExt.PhiBProd
open QOU.MathlibExt.FaddeevQuantumDilogarithm
open QOU.QBeta.PhiBProdProductConvergence
open QOU.QBeta.PhiBProdDivisor
namespace QOU.QBeta.PhiBProdLociDensity

/-- The denominator product's zero set is countable. -/
theorem den_zeros_countable (b : ℂ) (hβ : 0 < (b ^ 2).im) (hb : b ≠ 0) :
    {z : ℂ | (∏' k, denFactor b z k) = 0}.Countable := by
  refine (Set.countable_iUnion (fun k => denFactor_zeros_countable b hb k)).mono ?_
  intro z hz
  simp only [Set.mem_setOf_eq] at hz
  rw [Set.mem_iUnion]
  by_contra hcon
  push_neg at hcon
  exact tprod_denFactor_ne_zero b z hβ (fun k => hcon k) hz

end QOU.QBeta.PhiBProdLociDensity
