import QOU.Transcendental.QCalculus.PhiBProdZeroIsolation.DenOrderNeTop

/-!
# `PhiBProdZeroIsolation`, step 5 of 6: `phiBProd_order_ne_top`

Split from `QOU.Transcendental.QCalculus.PhiBProdZeroIsolation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdZeroIsolation.lean`.

Archimedean step: T3 phiBProd_order_ne_top
-/

open Complex Filter Topology Set
open QOU.MathlibExt.PhiBProd
open QOU.QBeta.PhiBProdProductConvergence
open QOU.QBeta.PhiBProdDivisor
namespace QOU.QBeta.PhiBProdZeroIsolation

/-- **`phiBProd`'s order is finite everywhere** (branch `Im b² > 0`). -/
theorem phiBProd_order_ne_top (b : ℂ) (hβ : 0 < (b ^ 2).im) (z : ℂ) :
    meromorphicOrderAt (phiBProd b) z ≠ ⊤ :=
  PhiBProdOrderNeTop.phiBProd_order_ne_top_of_products (numFactor b) (denFactor b)
    (analyticOnNhd_num_tprod b hβ).meromorphicOn (analyticOnNhd_den_tprod b hβ).meromorphicOn
    (num_order_ne_top b hβ) (den_order_ne_top b hβ) z

end QOU.QBeta.PhiBProdZeroIsolation
