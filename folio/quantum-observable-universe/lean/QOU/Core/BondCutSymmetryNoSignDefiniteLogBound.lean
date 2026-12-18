/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import QOU.Core.RingInverse

/-!
# Class B in bond-factor letters: the ring half

The algebraic half of `QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound`
(same namespace, same declaration names). Two order facts about bond factors that need no
logarithm: the common scale `c = 1/x + 1/y + 1/z` pushes each positive factor above one, and
the pinned like-species bonds satisfy `b_nn ≤ b_pp`. Over an ordered commutative ring, with
`1/z` read as `Ring.inverse z` and a unit hypothesis wherever an inverse must cancel.
-/

noncomputable section

namespace QOU.Hecke.BondCutSymmetryNoSignDefiniteLogBound

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

open QOU.Core.RingInverse in
/-- `(1/x + 1/y + 1/z)·x = 1 + x/y + x/z > 1` for positive `x, y, z`: the scale used to push
every bond factor above one. -/
theorem one_lt_scaled {x y z : K} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (hux : IsUnit x) (huy : IsUnit y) (huz : IsUnit z) :
    1 < (Ring.inverse x + Ring.inverse y + Ring.inverse z) * x := by
  have e := Ring.mul_inverse_cancel x hux
  have hy' := inverse_pos_of_pos hy huy
  have hz' := inverse_pos_of_pos hz huz
  have h1 : 0 < Ring.inverse y * x := mul_pos hy' hx
  have h2 : 0 < Ring.inverse z * x := mul_pos hz' hx
  nlinarith

open QOU.Core.RingInverse in
/-- The pinned like-species ordering `b_nn ≤ b_pp`:
`(q²)⁻¹/(q + 1/q) ≤ q²/(q + 1/q)` for `q ≥ 1`. -/
theorem pinned_bnn_le_bpp {q : K} (hq : 1 ≤ q) (hu : IsUnit q) :
    Ring.inverse (q ^ 2) * Ring.inverse (q + Ring.inverse q)
      ≤ q ^ 2 * Ring.inverse (q + Ring.inverse q) := by
  have hq0 : 0 < q := by linarith
  have hu2 : IsUnit (q ^ 2) := hu.pow 2
  have hinv : 0 < Ring.inverse q := inverse_pos_of_pos hq0 hu
  have hs : 0 < q + Ring.inverse q := by linarith
  have hsu : 0 ≤ Ring.inverse (q + Ring.inverse q) := by
    by_cases h : IsUnit (q + Ring.inverse q)
    · exact (inverse_pos_of_pos hs h).le
    · rw [Ring.inverse_non_unit _ h]
  have e := Ring.mul_inverse_cancel (q ^ 2) hu2
  have hp : 0 < Ring.inverse (q ^ 2) := inverse_pos_of_pos (by positivity) hu2
  have h1 : (1 : K) ≤ q ^ 2 := by nlinarith
  have hle : Ring.inverse (q ^ 2) ≤ q ^ 2 := by nlinarith
  exact mul_le_mul_of_nonneg_right hle hsu

end QOU.Hecke.BondCutSymmetryNoSignDefiniteLogBound
