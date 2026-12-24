import Mathlib.Analysis.Complex.LocallyUniformLimit
import QOU.Transcendental.QCalculus.PhiBProdFactorAnalytic

/-!
# `LocalUniformLimitEntire`, step 1 of 3: `analyticOnNhd_of_tendstoLocallyUniformlyOn`

Split from `QOU.Transcendental.QCalculus.LocalUniformLimitEntire` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LocalUniformLimitEntire.lean`.

Archimedean step: T2 analyticOnNhd_of_tendstoLocallyUniformlyOn
-/

open Set Filter Topology
open QOU.MathlibExt.PhiBProd
namespace QOU.QBeta.LocalUniformLimitEntire

/-- **Local-uniform limit of analytic functions is analytic** (Weierstrass + Cauchy).
A sequence `F n` analytic on an open `s ⊆ ℂ`, converging locally uniformly to `g`, has an
analytic limit `g`. -/
theorem analyticOnNhd_of_tendstoLocallyUniformlyOn
    {F : ℕ → ℂ → ℂ} {g : ℂ → ℂ} {s : Set ℂ} (hs : IsOpen s)
    (hF : ∀ n, AnalyticOnNhd ℂ (F n) s)
    (hlim : TendstoLocallyUniformlyOn F g Filter.atTop s) :
    AnalyticOnNhd ℂ g s := by
  have hdiff : DifferentiableOn ℂ g s :=
    hlim.differentiableOn (Filter.Eventually.of_forall fun n => (hF n).differentiableOn) hs
  exact hdiff.analyticOnNhd hs

end QOU.QBeta.LocalUniformLimitEntire
