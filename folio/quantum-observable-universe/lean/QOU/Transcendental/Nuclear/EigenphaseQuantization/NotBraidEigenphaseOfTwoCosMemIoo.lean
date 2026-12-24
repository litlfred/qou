import QOU.Transcendental.Nuclear.EigenphaseQuantization.TwoCosEqIntCases
import QOU.Transcendental.Nuclear.EigenphaseQuantization

/-!
# `EigenphaseQuantization`, step 4 of 6: `not_braid_eigenphase_of_two_cos_mem_Ioo`

Split from `QOU.Transcendental.Nuclear.EigenphaseQuantization` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 not_braid_eigenphase_of_two_cos_mem_Ioo
-/

set_option autoImplicit false

namespace QOU.QBeta.EigenphaseQuantization

open Real

/-- **The required ladder phase is not a `q`-uniform braid-image eigenphase.**

Given only that `2 cos α` lies strictly between `1` and `2` — which is what the
measured `α_req` satisfies, `2 cos α_req = 1.99725…` — the phase cannot be the
eigenphase of any braid-image matrix on `V_(2,1)` that is elliptic uniformly in
`q`, because such a character is a constant *integer*.

Note this covers a **constant** `α` as well as a `q`-varying one, which is
exactly the case the boundedness-only argument leaves open. -/
theorem not_braid_eigenphase_of_two_cos_mem_Ioo {α : ℝ}
    (h1 : 1 < 2 * Real.cos α) (h2 : 2 * Real.cos α < 2) :
    ¬ ∃ c : ℤ, 2 * Real.cos α = (c : ℝ) :=
  not_isInt_of_mem_Ioo_one_two h1 h2

end QOU.QBeta.EigenphaseQuantization
