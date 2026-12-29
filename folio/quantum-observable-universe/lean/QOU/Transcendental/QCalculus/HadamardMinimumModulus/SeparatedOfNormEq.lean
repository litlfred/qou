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
theorem separated_of_norm_eq {ι : Type*} {a : ι → ℂ} {σ r : ℝ}
    (hr : ∀ i, ‖a i‖ ^ (-σ) < |r - ‖a i‖|) {z : ℂ} (hz : ‖z‖ = r) (i : ι) :
    ‖a i‖ ^ (-σ) ≤ ‖z - a i‖ := by
  have := abs_norm_sub_norm_le z (a i)
  rw [hz] at this
  linarith [hr i]

end QOU.Mathlib.HadamardMinimumModulus
