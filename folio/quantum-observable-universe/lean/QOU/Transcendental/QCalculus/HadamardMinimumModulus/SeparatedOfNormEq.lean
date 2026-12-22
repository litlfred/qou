import QOU.Transcendental.QCalculus.HadamardMinimumModulus.ExistsSeparatedRadius

/-!
# `HadamardMinimumModulus`, step 9 of 15: `separated_of_norm_eq`

Split from `QOU.Transcendental.QCalculus.HadamardMinimumModulus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 separated_of_norm_eq
-/

namespace QOU.Mathlib.HadamardMinimumModulus

open HadamardFactorization
open QOU.Mathlib.CanonicalProductGrowth
open WeierstrassFactorEstimate (expSum)

/-- On a separated circle, every point is separated from every zero. -/
theorem separated_of_norm_eq {a : ℕ → ℂ} {σ r : ℝ}
    (hr : ∀ n, ‖a n‖ ^ (-σ) < |r - ‖a n‖|) {z : ℂ} (hz : ‖z‖ = r) (n : ℕ) :
    ‖a n‖ ^ (-σ) ≤ ‖z - a n‖ := by
  have := abs_norm_sub_norm_le z (a n)
  rw [hz] at this
  linarith [hr n]

end QOU.Mathlib.HadamardMinimumModulus
