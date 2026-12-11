import QOU.Transcendental.QCalculus.PhiBProdLociDensity.PhiBProdZerosCountable

/-!
# `PhiBProdLociDensity`, step 6 of 9: `phiBProd_shift_zeros_countable`

Split from `QOU.Transcendental.QCalculus.PhiBProdLociDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdLociDensity.lean`.

Archimedean step: T3 phiBProd_shift_zeros_countable
-/

open Complex Set
open QOU.MathlibExt.PhiBProd
open QOU.MathlibExt.FaddeevQuantumDilogarithm
open QOU.QBeta.PhiBProdProductConvergence
open QOU.QBeta.PhiBProdDivisor
namespace QOU.QBeta.PhiBProdLociDensity

/-- The zero set of `z ↦ phiBProd b (z + c)` is countable (a translate of `phiBProd`'s zeros). -/
theorem phiBProd_shift_zeros_countable (b c : ℂ) (hβ : 0 < (b ^ 2).im) (hb : b ≠ 0) :
    {z : ℂ | phiBProd b (z + c) = 0}.Countable := by
  refine ((phiBProd_zeros_countable b hβ hb).image (fun w => w - c)).mono ?_
  intro z hz
  simp only [Set.mem_setOf_eq] at hz
  exact ⟨z + c, hz, by ring⟩

end QOU.QBeta.PhiBProdLociDensity
