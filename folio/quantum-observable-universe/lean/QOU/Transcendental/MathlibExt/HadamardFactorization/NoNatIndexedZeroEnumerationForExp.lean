import QOU.Transcendental.MathlibExt.HadamardFactorization.IsEntireOfOrderLEExp
import QOU.Transcendental.MathlibExt.HadamardFactorization

/-!
# `HadamardFactorization`, step 8 of 11: `no_nat_indexed_zero_enumeration_for_exp`

Split from `QOU.Transcendental.MathlibExt.HadamardFactorization` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 no_nat_indexed_zero_enumeration_for_exp
-/

namespace HadamardFactorization

open scoped BigOperators

/-- The refutation: for `f = exp`, no `ℕ`-indexed zero enumeration exists. -/
theorem no_nat_indexed_zero_enumeration_for_exp :
    ¬ ∃ (a : ℕ → ℂ), ∀ n, Complex.exp (a n) = 0 := by
  rintro ⟨a, hz⟩
  exact Complex.exp_ne_zero (a 0) (hz 0)

end HadamardFactorization
