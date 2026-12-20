import QOU.Transcendental.MathlibExt.HadamardFactorization.WeierstrassFactorEqZeroIff
import QOU.Transcendental.MathlibExt.HadamardFactorization

/-!
# `HadamardFactorization`, step 4 of 11: `differentiable_weierstrassFactor`

Split from `QOU.Transcendental.MathlibExt.HadamardFactorization` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 differentiable_weierstrassFactor
-/

namespace HadamardFactorization

open scoped BigOperators

/-- Each Weierstrass primary factor is entire (a polynomial times the
    exponential of a polynomial). -/
theorem differentiable_weierstrassFactor (p : ℕ) :
    Differentiable ℂ (weierstrassFactor p) := by
  unfold weierstrassFactor
  fun_prop

end HadamardFactorization
