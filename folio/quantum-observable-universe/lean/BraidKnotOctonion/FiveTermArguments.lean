import Mathlib.Analysis.Complex.Norm
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# The five arguments of the five-term relation

The arguments are `x, y, y/x, (1 - x⁻¹)/(1 - y⁻¹), (1 - x)/(1 - y)`. This file has the algebra that
the lifted five-term relation uses: the fourth argument without inverses, the complements
`1 - z`, the values at `0 < y < x < 1`, and the sign of the imaginary part of a quotient.

-- Ref: [neumann2004] W. D. Neumann, arXiv:math/0307092 (Geom. Topol. 8 (2004)), §2.
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex

/-- The five arguments of the five-term relation. -/
noncomputable def five (x y : ℂ) : Fin 5 → ℂ :=
  ![x, y, y / x, (1 - x⁻¹) / (1 - y⁻¹), (1 - x) / (1 - y)]

/-- The pairs `(x, y)` that parametrise the five-term relation. -/
def Good (x y : ℂ) : Prop := x ≠ y ∧ x ≠ 0 ∧ x ≠ 1 ∧ y ≠ 0 ∧ y ≠ 1

theorem Good.ne {x y : ℂ} (h : Good x y) :
    x ≠ 0 ∧ 1 - x ≠ 0 ∧ y ≠ 0 ∧ 1 - y ≠ 0 ∧ x - y ≠ 0 :=
  ⟨h.2.1, sub_ne_zero.mpr (Ne.symm h.2.2.1), h.2.2.2.1, sub_ne_zero.mpr (Ne.symm h.2.2.2.2),
    sub_ne_zero.mpr h.1⟩

theorem inv_ne {y : ℂ} (h0 : y ≠ 0) (h1 : 1 - y ≠ 0) : 1 - y⁻¹ ≠ 0 := by
  intro h
  apply h1
  have : y * (1 - y⁻¹) = 0 := by rw [h, mul_zero]
  rw [mul_sub, mul_inv_cancel₀ h0, mul_one] at this
  linear_combination -this

/-- The third argument without inverses. -/
theorem five_three {x y : ℂ} (h : Good x y) :
    five x y 3 = y * (1 - x) / (x * (1 - y)) := by
  obtain ⟨hx, hx1, hy, hy1, -⟩ := h.ne
  have hy2 := inv_ne hy hy1
  change (1 - x⁻¹) / (1 - y⁻¹) = _
  rw [div_eq_div_iff hy2 (mul_ne_zero hx hy1)]
  linear_combination -(1 - y) * mul_inv_cancel₀ hx + (1 - x) * mul_inv_cancel₀ hy

/-- The complements of the five arguments. -/
theorem one_sub_five {x y : ℂ} (h : Good x y) :
    1 - five x y 2 = (x - y) / x ∧ 1 - five x y 3 = (x - y) / (x * (1 - y)) ∧
      1 - five x y 4 = (x - y) / (1 - y) := by
  obtain ⟨hx, -, -, hy1, -⟩ := h.ne
  refine ⟨?_, ?_, ?_⟩
  · change 1 - y / x = _
    rw [sub_div, div_self hx]
  · have h3 := mul_ne_zero hx hy1
    rw [five_three h, eq_div_iff h3, sub_mul, one_mul, div_mul_cancel₀ _ h3]
    ring
  · change 1 - (1 - x) / (1 - y) = _
    rw [eq_div_iff hy1, sub_mul, one_mul, div_mul_cancel₀ _ hy1]
    ring

theorem five_ne {x y : ℂ} (h : Good x y) (i : Fin 5) : five x y i ≠ 0 ∧ five x y i ≠ 1 := by
  obtain ⟨hx, hx1, hy, hy1, hxy⟩ := h.ne
  obtain ⟨c2, c3, c4⟩ := one_sub_five h
  have key : ∀ z : ℂ, 1 - z ≠ 0 → z ≠ 1 := fun z hz h => hz (by rw [h, sub_self])
  fin_cases i
  · exact ⟨hx, h.2.2.1⟩
  · exact ⟨hy, h.2.2.2.2⟩
  · refine ⟨div_ne_zero hy hx, key _ ?_⟩
    change 1 - five x y 2 ≠ 0
    rw [c2]
    exact div_ne_zero hxy hx
  · refine ⟨?_, key _ ?_⟩
    · change five x y 3 ≠ 0
      rw [five_three h]
      exact div_ne_zero (mul_ne_zero hy hx1) (mul_ne_zero hx hy1)
    · change 1 - five x y 3 ≠ 0
      rw [c3]
      exact div_ne_zero hxy (mul_ne_zero hx hy1)
  · refine ⟨div_ne_zero hx1 hy1, key _ ?_⟩
    change 1 - five x y 4 ≠ 0
    rw [c4]
    exact div_ne_zero hxy hy1

section Real

variable {x y : ℝ} (h0 : 0 < y) (hyx : y < x) (h1 : x < 1)
include h0 hyx h1

theorem good_ofReal : Good (x : ℂ) y := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_cast <;> linarith

theorem five_ofReal : ∃ t : Fin 5 → ℝ, (∀ i, five (x : ℂ) y i = (t i : ℂ) ∧ 0 < t i ∧ t i < 1) ∧
    t 0 = x ∧ t 1 = y ∧ t 2 = y / x ∧ t 3 = y * (1 - x) / (x * (1 - y)) ∧
      t 4 = (1 - x) / (1 - y) := by
  have hx : 0 < x := h0.trans hyx
  have hy1 : y < 1 := hyx.trans h1
  have h1y : 0 < 1 - y := by linarith
  have h1x : 0 < 1 - x := by linarith
  refine ⟨![x, y, y / x, y * (1 - x) / (x * (1 - y)), (1 - x) / (1 - y)], fun i => ?_,
    rfl, rfl, rfl, rfl, rfl⟩
  fin_cases i
  · exact ⟨rfl, hx, h1⟩
  · exact ⟨rfl, h0, hy1⟩
  · refine ⟨?_, div_pos h0 hx, (div_lt_one hx).mpr hyx⟩
    change (y : ℂ) / x = ((y / x : ℝ) : ℂ)
    push_cast; rfl
  · refine ⟨?_, div_pos (mul_pos h0 h1x) (mul_pos hx h1y),
      (div_lt_one (mul_pos hx h1y)).mpr (by nlinarith)⟩
    change five (x : ℂ) y 3 = ((y * (1 - x) / (x * (1 - y)) : ℝ) : ℂ)
    rw [five_three (good_ofReal h0 hyx h1)]
    push_cast; rfl
  · refine ⟨?_, div_pos h1x h1y, (div_lt_one h1y).mpr (by linarith)⟩
    change (1 - (x : ℂ)) / (1 - y) = (((1 - x) / (1 - y) : ℝ) : ℂ)
    push_cast; rfl

end Real

theorem div_im_pos_iff {z w : ℂ} (hw : w ≠ 0) :
    0 < (z / w).im ↔ 0 < z.im * w.re - z.re * w.im := by
  have hn : 0 < normSq w := normSq_pos.mpr hw
  rw [div_im, ← sub_div]
  exact ⟨fun h => by simpa [hn] using (div_pos_iff_of_pos_right hn).mp h, fun h => div_pos h hn⟩

end ExtendedBloch
