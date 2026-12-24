/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# A cubic with negative leading coefficient

Over an ordered commutative ring, a cubic with an invertible negative leading coefficient lies below a line of slope `-3`
on the nonnegative elements. The inverse of the coefficient is given as an element; the ring need not be a field.
-/

namespace MathlibExt

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem exists_cubic_le {β β' : R} (hβ : 0 < β) (hi : β * β' = 1) (M : R) :
    ∃ K, ∀ v : R, 0 ≤ v → -(β * v ^ 3) + M * v ^ 2 + M * v + M ≤ K - 3 * v := by
  have hβ' : 0 < β' := pos_of_mul_pos_right (by rw [hi]; exact one_pos) hβ.le
  have hM := le_abs_self M
  obtain ⟨m, hm'⟩ : ∃ m, m = |M| + 3 := ⟨_, rfl⟩
  have m3 : 3 ≤ m := by have := abs_nonneg M; linarith
  have hm : M ≤ m := by linarith
  obtain ⟨L, hL⟩ : ∃ L, L = 3 * m * β' + 1 := ⟨_, rfl⟩
  have L1 : 1 ≤ L := by have : 0 ≤ 3 * m * β' := by positivity
                        linarith
  have bL : 3 * m ≤ β * L := by
    rw [show β * L = 3 * m * (β * β') + β by rw [hL]; ring, hi]; linarith
  refine ⟨4 * m * L ^ 2, fun v hv => ?_⟩
  have e1 : M * v ^ 2 ≤ m * v ^ 2 := mul_le_mul_of_nonneg_right hm (sq_nonneg v)
  have e2 : (M + 3) * v ≤ 2 * m * v := mul_le_mul_of_nonneg_right (by linarith) hv
  rcases le_total v L with h | h
  · have a : v ^ 2 ≤ L ^ 2 := pow_le_pow_left₀ hv h 2
    have b : v ≤ L ^ 2 := h.trans (by nlinarith)
    have c : 1 ≤ L ^ 2 := by nlinarith
    have d := mul_nonneg hβ.le (pow_nonneg hv 3)
    nlinarith [mul_le_mul_of_nonneg_left a (by linarith : 0 ≤ m), mul_le_mul_of_nonneg_left b (by linarith : 0 ≤ 2 * m), mul_le_mul_of_nonneg_left c (by linarith : 0 ≤ m)]
  · have v1 : 1 ≤ v := L1.trans h
    have a : 3 * m * v ^ 2 ≤ β * v ^ 3 := by
      have := mul_le_mul_of_nonneg_right (bL.trans (mul_le_mul_of_nonneg_left h hβ.le)) (sq_nonneg v)
      calc _ ≤ _ := this
        _ = _ := by ring
    have b : v ≤ v ^ 2 := by nlinarith
    have c : 1 ≤ L ^ 2 := by nlinarith
    nlinarith [mul_le_mul_of_nonneg_left b (by linarith : 0 ≤ 2 * m), mul_le_mul_of_nonneg_left c (by linarith : 0 ≤ 4 * m)]

end MathlibExt
