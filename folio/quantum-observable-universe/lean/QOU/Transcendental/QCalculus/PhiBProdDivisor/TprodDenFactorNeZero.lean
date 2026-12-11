import QOU.Transcendental.QCalculus.PhiBProdDivisor.TprodNumFactorNeZero

/-!
# `PhiBProdDivisor`, step 4 of 5: `tprod_denFactor_ne_zero`

Split from `QOU.Transcendental.QCalculus.PhiBProdDivisor` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdDivisor.lean`.

Archimedean step: T3 tprod_denFactor_ne_zero
-/

open Complex
open QOU.MathlibExt.PhiBProd
namespace QOU.QBeta.PhiBProdDivisor

/-- **The denominator product has no spurious zeros** (hence `phiBProd` has no spurious
poles). On the branch `Im b² > 0`, if every `denFactor b z k ≠ 0` (`z` off the dual
lattice), then `∏' k, denFactor b z k ≠ 0`. -/
theorem tprod_denFactor_ne_zero (b z : ℂ) (hβ : 0 < (b ^ 2).im)
    (hz : ∀ k, denFactor b z k ≠ 0) :
    (∏' k, denFactor b z k) ≠ 0 :=
  tprod_one_add_ne_zero_of_summable hz (summable_norm_denExp b z hβ)

end QOU.QBeta.PhiBProdDivisor
