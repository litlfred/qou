import QOU.Transcendental.QCalculus.PhiBProdProductConvergence.AnalyticOnNhdDenTprod

/-!
# `PhiBProdProductConvergence`, step 6 of 7: `phiBProd_meromorphicOn`

Split from `QOU.Transcendental.QCalculus.PhiBProdProductConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdProductConvergence.lean`.

Archimedean step: T3 phiBProd_meromorphicOn
-/

open Set Filter Topology Complex
open QOU.MathlibExt.PhiBProd
namespace QOU.QBeta.PhiBProdProductConvergence

/-- **`phiBProd b` is meromorphic on `ℂ` — unconditionally, on the branch `Im b² > 0`.**
Input 1 of the Faddeev keystone is now closed with no remaining analytic hypothesis: the two
products are entire (local-uniform limits of entire partial products) and their quotient is
meromorphic. -/
theorem phiBProd_meromorphicOn (b : ℂ) (hβ : 0 < (b ^ 2).im) :
    MeromorphicOn (phiBProd b) univ :=
  PhiBProdMeromorphic.phiBProd_meromorphicOn_of_analytic (numFactor b) (denFactor b)
    (analyticOnNhd_num_tprod b hβ) (analyticOnNhd_den_tprod b hβ)

end QOU.QBeta.PhiBProdProductConvergence
