import QOU.Transcendental.MathlibExt.BoundedMeromorphicLiouville.EntireOfMeromorphicNFOnBounded
import Mathlib.Analysis.Meromorphic.NormalForm
import Mathlib.Analysis.Meromorphic.Order
import Mathlib.Analysis.Complex.Basic

/-!
# `BoundedMeromorphicLiouville`, step 3 of 3: `entire_toMeromorphicNFOn_of_bounded`

Split from `QOU.Transcendental.MathlibExt.BoundedMeromorphicLiouville` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 entire_toMeromorphicNFOn_of_bounded
-/


open Filter Topology Bornology

namespace BoundedMeromorphicLiouville


/-- **Bounded ⇒ the normal-form representative is entire.** For any `f`, if its
normal-form representative `g = toMeromorphicNFOn f univ` is bounded, then `g` is
entire. This is the boundedness analogue of brick (c)
(`RatioEntire.entire_toMeromorphicNFOn_div_of_same_order`): there the ratio is made
entire by matching divisors; here, by a uniform growth bound (the state-integral
endowment). -/
theorem entire_toMeromorphicNFOn_of_bounded {f : ℂ → ℂ} {C : ℝ}
    (hbdd : ∀ z, ‖toMeromorphicNFOn f Set.univ z‖ ≤ C) :
    Differentiable ℂ (toMeromorphicNFOn f Set.univ) :=
  entire_of_meromorphicNFOn_bounded (meromorphicNFOn_toMeromorphicNFOn f Set.univ) hbdd


end BoundedMeromorphicLiouville
