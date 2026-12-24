import QOU.Transcendental.QCalculus.PhiBProdZeroIsolation.NumOrderNeTop

/-!
# `PhiBProdZeroIsolation`, step 4 of 6: `den_order_ne_top`

Split from `QOU.Transcendental.QCalculus.PhiBProdZeroIsolation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdZeroIsolation.lean`.

Archimedean step: T3 den_order_ne_top
-/

open Complex Filter Topology Set
open QOU.MathlibExt.PhiBProd
open QOU.QBeta.PhiBProdProductConvergence
open QOU.QBeta.PhiBProdDivisor
namespace QOU.QBeta.PhiBProdZeroIsolation

/-- The denominator product has order ≠ ⊤ everywhere. -/
theorem den_order_ne_top (b : ℂ) (hβ : 0 < (b ^ 2).im) (z : ℂ) :
    meromorphicOrderAt (fun z => ∏' k, denFactor b z k) z ≠ ⊤ := by
  have hana : AnalyticOnNhd ℂ (fun z => ∏' k, denFactor b z k) univ :=
    analyticOnNhd_den_tprod b hβ
  have hanaz : AnalyticAt ℂ (fun z => ∏' k, denFactor b z k) z := hana z (mem_univ z)
  rcases hanaz.eventually_eq_zero_or_eventually_ne_zero with hzero | hne
  · exfalso
    have heqOn : EqOn (fun z => ∏' k, denFactor b z k) 0 univ :=
      hana.eqOn_zero_of_preconnected_of_eventuallyEq_zero isPreconnected_univ (mem_univ z) hzero
    exact tprod_denFactor_ne_zero b 0 hβ (denFactor_zero_ne_zero b hβ) (heqOn (mem_univ 0))
  · rw [meromorphicOrderAt_ne_top_iff_eventually_ne_zero hanaz.meromorphicAt]; exact hne

end QOU.QBeta.PhiBProdZeroIsolation
