import QOU.Transcendental.QCalculus.LocalUniformLimitEntire.AnalyticOnNhdOfTendstoLocallyUniformlyOn

/-!
# `LocalUniformLimitEntire`, step 2 of 3: `phiBProd_num_analytic_of_tendsto`

Split from `QOU.Transcendental.QCalculus.LocalUniformLimitEntire` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LocalUniformLimitEntire.lean`.

Archimedean step: T2 phiBProd_num_analytic_of_tendsto
-/

open Set Filter Topology
open QOU.MathlibExt.PhiBProd
namespace QOU.QBeta.LocalUniformLimitEntire

/-- **The numerator infinite product is entire, given local-uniform convergence.** The
partial products `∏_{k ∈ range n} numFactor b · k` are entire (`analyticOnNhd_numPartial`);
if they converge locally uniformly to the `tprod`, that product is entire. -/
theorem phiBProd_num_analytic_of_tendsto (b : ℂ)
    (hconv : TendstoLocallyUniformlyOn
      (fun n z => ∏ k ∈ Finset.range n, numFactor b z k)
      (fun z => ∏' k, numFactor b z k) Filter.atTop univ) :
    AnalyticOnNhd ℂ (fun z => ∏' k, numFactor b z k) univ :=
  analyticOnNhd_of_tendstoLocallyUniformlyOn isOpen_univ
    (fun n => PhiBProdFactorAnalytic.analyticOnNhd_numPartial b (Finset.range n)) hconv

end QOU.QBeta.LocalUniformLimitEntire
