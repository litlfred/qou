import QOU.Transcendental.QCalculus.PhiBProdDivisor.SummableNormDenExp

/-!
# `PhiBProdDivisor`, step 3 of 5: `tprod_numFactor_ne_zero`

Split from `QOU.Transcendental.QCalculus.PhiBProdDivisor` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdDivisor.lean`.

Archimedean step: T3 tprod_numFactor_ne_zero
-/

open Complex
open QOU.MathlibExt.PhiBProd
namespace QOU.QBeta.PhiBProdDivisor

/-- **The numerator product has no spurious zeros.** On the branch `Im b² > 0`, if every
`numFactor b z k ≠ 0` (i.e. `z` is off the `b`-zero-lattice), the whole product
`∏' k, numFactor b z k ≠ 0`. So `phiBProd`'s numerator vanishes *exactly* where a factor
does — no hidden zeros. -/
theorem tprod_numFactor_ne_zero (b z : ℂ) (hβ : 0 < (b ^ 2).im)
    (hz : ∀ k, numFactor b z k ≠ 0) :
    (∏' k, numFactor b z k) ≠ 0 :=
  tprod_one_add_ne_zero_of_summable hz (summable_norm_numExp b z hβ)

end QOU.QBeta.PhiBProdDivisor
