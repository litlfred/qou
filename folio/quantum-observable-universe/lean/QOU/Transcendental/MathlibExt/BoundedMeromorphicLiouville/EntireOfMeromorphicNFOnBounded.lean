import QOU.Transcendental.MathlibExt.BoundedMeromorphicLiouville
import Mathlib.Analysis.Meromorphic.NormalForm
import Mathlib.Analysis.Meromorphic.Order
import Mathlib.Analysis.Complex.Basic

/-!
# `BoundedMeromorphicLiouville`, step 2 of 3: `entire_of_meromorphicNFOn_bounded`

Split from `QOU.Transcendental.MathlibExt.BoundedMeromorphicLiouville` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 entire_of_meromorphicNFOn_bounded
-/


open Filter Topology Bornology

namespace BoundedMeromorphicLiouville


/-- **Bounded meromorphic-normal-form ⇒ entire.** A function in meromorphic normal
form on `ℂ` that is bounded has nonnegative order everywhere (no poles), and a
normal-form function of nonnegative order is analytic — so it is entire. -/
theorem entire_of_meromorphicNFOn_bounded {g : ℂ → ℂ} {C : ℝ}
    (hg : MeromorphicNFOn g Set.univ) (hbdd : ∀ z, ‖g z‖ ≤ C) :
    Differentiable ℂ g := by
  intro z
  have hord : 0 ≤ meromorphicOrderAt g z := meromorphicOrderAt_nonneg_of_bounded hbdd z
  exact ((hg (Set.mem_univ z)).meromorphicOrderAt_nonneg_iff_analyticAt.1 hord).differentiableAt


end BoundedMeromorphicLiouville
