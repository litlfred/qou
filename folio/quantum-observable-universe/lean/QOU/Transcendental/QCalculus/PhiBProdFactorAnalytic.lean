import QOU.Transcendental.QCalculus.PhiBProdFactorAnalytic.AnalyticOnNhdNumPartial

/-!
# The `phiBProd` factors are entire; finite partial products are entire (input-1 infra)

`PhiBProdMeromorphic.phiBProd_meromorphicOn_of_analytic` (input 1, merged #4223) discharges
`MeromorphicOn (phiBProd b)` *given* that the two infinite products are analytic on `ℂ`.
This file builds the **infrastructure floor** of that hypothesis: each individual factor is
**entire** (a composite `1 + exp(affine in z)`), and every **finite partial product** is
entire (`Finset.analyticOnNhd_prod`).

The remaining gap to the *infinite* product's analyticity is the analytic-limit step —
a locally-uniformly-convergent product of entire functions is entire
(`Mathlib.Analysis.Complex.LocallyUniformLimit`) — plus the partial-products → `tprod`
local-uniform convergence estimate (available from `PhiBProd`'s geometric `Multipliable`
bounds for `Im b² > 0`). This file lands the factor/partial-product half unconditionally;
the convergence half is the named next infra brick.

Verified `lean`-direct against the pinned Mathlib `Complex.Analytic` cone (built from source)
+ `PhiBProd`. Sorry-free.

-- Ref: [leitner2026] docs/audits/2026-07-25-faddeev-uniqueness-keystone-state.md

The earlier steps of this file are a chain of modules under `PhiBProdFactorAnalytic/`, one
archimedean step each (issue #12834).

Archimedean step: T1 analyticOnNhd_denPartial
-/
open Set Complex
open QOU.MathlibExt.PhiBProd

namespace QOU.QBeta.PhiBProdFactorAnalytic

/-- **Every finite partial denominator product is entire.** -/
theorem analyticOnNhd_denPartial (b : ℂ) (N : Finset ℕ) :
    AnalyticOnNhd ℂ (fun z => ∏ k ∈ N, denFactor b z k) univ := by
  have heq : (fun z : ℂ => ∏ k ∈ N, denFactor b z k)
      = ∏ n ∈ N, (fun z : ℂ => denFactor b z n) := by
    funext z; rw [Finset.prod_apply]
  rw [heq]
  exact Finset.analyticOnNhd_prod N (fun k _ => analyticOnNhd_denFactor b k)

end QOU.QBeta.PhiBProdFactorAnalytic
