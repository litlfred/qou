import QOU.Transcendental.QCalculus.PhiBProdProductConvergence
import QOU.Transcendental.QCalculus.FaddeevPhiStripGrowth
import QOU.Transcendental.MathlibExt.MeromorphicPuncturedBoundedReal
import Mathlib.Analysis.Meromorphic.NormalForm
import Mathlib.Analysis.Analytic.Constructions

/-!
# `PhiBProdHrRatio`, step 1 of 3: `phiBProd_analyticAt_of_ne_zero`

Split from `QOU.Transcendental.QCalculus.PhiBProdHrRatio` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdHrRatio.lean`.

Archimedean step: T3 phiBProd_analyticAt_of_ne_zero
-/

open Complex Filter Topology Set
open QOU.MathlibExt.PhiBProd
open QOU.QBeta.PhiBProdProductConvergence
open MeromorphicPuncturedBounded
namespace QOU.QBeta.PhiBProdHrRatio

/-- **`phiBProd` is analytic where it is nonzero.** `phiBProd = num/den` with `num`, `den`
entire; `phiBProd z ≠ 0` forces `den z ≠ 0`, so the quotient is analytic at `z`. -/
theorem phiBProd_analyticAt_of_ne_zero (b z : ℂ) (hβ : 0 < (b ^ 2).im)
    (hz : phiBProd b z ≠ 0) : AnalyticAt ℂ (phiBProd b) z := by
  have hden : (fun z => ∏' k, denFactor b z k) z ≠ 0 := by
    intro h
    apply hz
    simp only [phiBProd, h, div_zero]
  have hnum_ana : AnalyticAt ℂ (fun z => ∏' k, numFactor b z k) z :=
    analyticOnNhd_num_tprod b hβ z (mem_univ z)
  have hden_ana : AnalyticAt ℂ (fun z => ∏' k, denFactor b z k) z :=
    analyticOnNhd_den_tprod b hβ z (mem_univ z)
  have hfun : phiBProd b
      = (fun z => ∏' k, numFactor b z k) / (fun z => ∏' k, denFactor b z k) := by
    funext z; rfl
  rw [hfun]
  exact hnum_ana.div hden_ana hden

end QOU.QBeta.PhiBProdHrRatio
