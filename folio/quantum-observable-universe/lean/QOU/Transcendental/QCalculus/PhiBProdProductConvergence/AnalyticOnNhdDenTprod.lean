import QOU.Transcendental.QCalculus.PhiBProdProductConvergence.AnalyticOnNhdNumTprod

/-!
# `PhiBProdProductConvergence`, step 5 of 7: `analyticOnNhd_den_tprod`

Split from `QOU.Transcendental.QCalculus.PhiBProdProductConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdProductConvergence.lean`.

Archimedean step: T3 analyticOnNhd_den_tprod
-/

open Set Filter Topology Complex
open QOU.MathlibExt.PhiBProd
namespace QOU.QBeta.PhiBProdProductConvergence

/-- **The denominator infinite product is entire** on the branch `Im b² > 0`. -/
theorem analyticOnNhd_den_tprod (b : ℂ) (hβ : 0 < (b ^ 2).im) :
    AnalyticOnNhd ℂ (fun z => ∏' k, denFactor b z k) univ :=
  LocalUniformLimitEntire.phiBProd_den_analytic_of_tendsto b
    (tendstoLocallyUniformlyOn_denFactor b hβ)

end QOU.QBeta.PhiBProdProductConvergence
