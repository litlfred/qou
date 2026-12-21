import QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion.CosNegTwoPiMul
import QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion

/-!
# `BraidImageEigenphaseExclusion`, step 3 of 7: `cos_pi_add_nat_two_pi`

Split from `QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cos_pi_add_nat_two_pi
-/

set_option autoImplicit false

namespace QOU.QBeta.BraidImageEigenphase

open Real Polynomial

/-- `cos` at an odd multiple of `π` is `−1`. -/
theorem cos_pi_add_nat_two_pi (k : ℕ) :
    Real.cos (π + (k : ℝ) * (2 * π)) = -1 := by
  induction k with
  | zero => simp
  | succ n ih =>
      have e : π + ((n + 1 : ℕ) : ℝ) * (2 * π) = (π + (n : ℝ) * (2 * π)) + 2 * π := by
        push_cast; ring
      rw [e, Real.cos_add_two_pi, ih]

end QOU.QBeta.BraidImageEigenphase
