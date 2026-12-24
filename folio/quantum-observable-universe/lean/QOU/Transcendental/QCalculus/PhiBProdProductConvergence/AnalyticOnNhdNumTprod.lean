import QOU.Transcendental.QCalculus.PhiBProdProductConvergence.TendstoLocallyUniformlyOnDenFactor

/-!
# `PhiBProdProductConvergence`, step 4 of 7: `analyticOnNhd_num_tprod`

Split from `QOU.Transcendental.QCalculus.PhiBProdProductConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdProductConvergence.lean`.

Archimedean step: T3 analyticOnNhd_num_tprod
-/

open Set Filter Topology Complex
open QOU.MathlibExt.PhiBProd
namespace QOU.QBeta.PhiBProdProductConvergence

/-- **The numerator infinite product is entire** on the branch `Im b² > 0`. -/
theorem analyticOnNhd_num_tprod (b : ℂ) (hβ : 0 < (b ^ 2).im) :
    AnalyticOnNhd ℂ (fun z => ∏' k, numFactor b z k) univ :=
  LocalUniformLimitEntire.phiBProd_num_analytic_of_tendsto b
    (tendstoLocallyUniformlyOn_numFactor b hβ)

end QOU.QBeta.PhiBProdProductConvergence
