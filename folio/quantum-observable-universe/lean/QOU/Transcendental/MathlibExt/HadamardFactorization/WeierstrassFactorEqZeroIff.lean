import QOU.Transcendental.MathlibExt.HadamardFactorization.WeierstrassFactorGenusZero
import QOU.Transcendental.MathlibExt.HadamardFactorization

/-!
# `HadamardFactorization`, step 3 of 11: `weierstrassFactor_eq_zero_iff`

Split from `QOU.Transcendental.MathlibExt.HadamardFactorization` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 weierstrassFactor_eq_zero_iff
-/

namespace HadamardFactorization

open scoped BigOperators

/-- A primary factor vanishes exactly at `z = 1` (the exponential never
    vanishes, so the only zero comes from the linear factor). -/
theorem weierstrassFactor_eq_zero_iff (p : ℕ) (z : ℂ) :
    weierstrassFactor p z = 0 ↔ z = 1 := by
  unfold weierstrassFactor
  rw [mul_eq_zero, sub_eq_zero]
  constructor
  · rintro (h | h)
    · exact h.symm
    · exact absurd h (Complex.exp_ne_zero _)
  · intro h; exact Or.inl h.symm

end HadamardFactorization
