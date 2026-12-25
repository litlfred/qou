import QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion.CosPiAddNatTwoPi
import QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion

/-!
# `BraidImageEigenphaseExclusion`, step 4 of 7: `cos_neg_two_pi_mul_add_pi`

Split from `QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cos_neg_two_pi_mul_add_pi
-/

set_option autoImplicit false

namespace QOU.QBeta.BraidImageEigenphase

open Real Polynomial

/-- `cos` at a non-positive odd multiple of `π` is `−1`. -/
theorem cos_neg_two_pi_mul_add_pi (k : ℕ) :
    Real.cos (-((k : ℝ) * (2 * π) + π)) = -1 := by
  rw [Real.cos_neg, add_comm, cos_pi_add_nat_two_pi]

end QOU.QBeta.BraidImageEigenphase
