import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NoncommRing

/-!
# Orientation projector facts (N43 readings (a), (e))

For an involution `R` (`R*R = 1`, orientation reversal) in any ring, the doubled projectors
`e± = 1 ± R` satisfy `e₊ + e₋ = 2`, `e±² = 2 e±` and `e₊ e₋ = 0`. Where `2` is a unit,
`P± = e±/2` are the complementary idempotents; the statements here are their cleared forms, with
no fraction (owner ruling 2026-12-07, "No fractions"). Averaging the weights `1` (forward) and `0`
(backward) is `2 · w = 1 + 0`. Scope (a): shows the `1/2` of reading (a) IS the two-orientation
average of reading (e) by construction, and that nothing in the projector algebra fixes the
weight; it does not derive it.
-/
set_option autoImplicit false

namespace QOU.Nuclear.OrientationProjector
variable {A : Type*} [Ring A]

/-- The doubled forward projector `e₊ = 1 + R` (`= 2 P₊`). -/
def ePlus (R : A) : A := 1 + R
/-- The doubled backward projector `e₋ = 1 − R` (`= 2 P₋`). -/
def eMinus (R : A) : A := 1 - R

/-- `e₊ + e₋ = 2`, the cleared form of `P₊ + P₋ = 1`. -/
theorem plus_add_minus (R : A) : ePlus R + eMinus R = 2 := by
  unfold ePlus eMinus; rw [← one_add_one_eq_two]; abel

/-- `e₊² = 2 e₊`, the cleared form of `P₊² = P₊`. -/
theorem plus_idem (R : A) (hR : R * R = 1) : ePlus R * ePlus R = 2 * ePlus R := by
  unfold ePlus
  have e : (1 + R) * (1 + R) = 1 + R + R + R * R := by noncomm_ring
  rw [e, hR, ← one_add_one_eq_two]; noncomm_ring

/-- `e₋² = 2 e₋`, the cleared form of `P₋² = P₋`. -/
theorem minus_idem (R : A) (hR : R * R = 1) : eMinus R * eMinus R = 2 * eMinus R := by
  unfold eMinus
  have e : (1 - R) * (1 - R) = 1 - R - R + R * R := by noncomm_ring
  rw [e, hR, ← one_add_one_eq_two]; noncomm_ring

/-- `e₊ e₋ = 0`: the two orientations are complementary. -/
theorem plus_mul_minus (R : A) (hR : R * R = 1) : ePlus R * eMinus R = 0 := by
  unfold ePlus eMinus
  have e : (1 + R) * (1 - R) = 1 - R * R := by noncomm_ring
  rw [e, hR, sub_self]

/-- Averaging forward weight `1` and backward weight `0`, in cleared form: the average `w`
satisfies `2 · w = 1 + 0 = 1`, which is the coefficient relating `e₊` to `P₊`. Any other split
of the two weights is a different weight. -/
theorem average_half (w : A) (hw : 2 * w = 1 + 0) : 2 * w = 1 := by
  rw [hw, add_zero]

end QOU.Nuclear.OrientationProjector
