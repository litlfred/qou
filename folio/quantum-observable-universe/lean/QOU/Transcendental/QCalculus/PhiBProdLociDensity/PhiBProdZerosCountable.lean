import QOU.Transcendental.QCalculus.PhiBProdLociDensity.DenZerosCountable

/-!
# `PhiBProdLociDensity`, step 5 of 9: `phiBProd_zeros_countable`

Split from `QOU.Transcendental.QCalculus.PhiBProdLociDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdLociDensity.lean`.

Archimedean step: T3 phiBProd_zeros_countable
-/

open Complex Set
open QOU.MathlibExt.PhiBProd
open QOU.MathlibExt.FaddeevQuantumDilogarithm
open QOU.QBeta.PhiBProdProductConvergence
open QOU.QBeta.PhiBProdDivisor
namespace QOU.QBeta.PhiBProdLociDensity

/-- **`phiBProd`'s zero set is countable**: `phiBProd = num·den⁻¹`, so it vanishes only where
`num` or `den` does, both countable. -/
theorem phiBProd_zeros_countable (b : ℂ) (hβ : 0 < (b ^ 2).im) (hb : b ≠ 0) :
    {z : ℂ | phiBProd b z = 0}.Countable := by
  refine ((num_zeros_countable b hβ hb).union (den_zeros_countable b hβ hb)).mono ?_
  intro z hz
  simp only [Set.mem_setOf_eq, phiBProd, div_eq_mul_inv] at hz
  rcases mul_eq_zero.mp hz with h | h
  · exact Or.inl h
  · exact Or.inr (inv_eq_zero.mp h)

end QOU.QBeta.PhiBProdLociDensity
