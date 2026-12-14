import QOU.Transcendental.QCalculus.PhiBProdFactorAnalytic.AnalyticOnNhdDenFactor

/-!
# `PhiBProdFactorAnalytic`, step 3 of 4: `analyticOnNhd_numPartial`

Split from `QOU.Transcendental.QCalculus.PhiBProdFactorAnalytic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdFactorAnalytic.lean`.

Archimedean step: T1 analyticOnNhd_numPartial
-/

open Set Complex
open QOU.MathlibExt.PhiBProd
namespace QOU.QBeta.PhiBProdFactorAnalytic

/-- **Every finite partial numerator product is entire** — a finite product of entire
factors. The `AnalyticOnNhd` of the *infinite* product then reduces to the
local-uniform-limit step. -/
theorem analyticOnNhd_numPartial (b : ℂ) (N : Finset ℕ) :
    AnalyticOnNhd ℂ (fun z => ∏ k ∈ N, numFactor b z k) univ := by
  have heq : (fun z : ℂ => ∏ k ∈ N, numFactor b z k)
      = ∏ n ∈ N, (fun z : ℂ => numFactor b z n) := by
    funext z; rw [Finset.prod_apply]
  rw [heq]
  exact Finset.analyticOnNhd_prod N (fun k _ => analyticOnNhd_numFactor b k)

end QOU.QBeta.PhiBProdFactorAnalytic
