/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Points on a horizontal line, and steps into a strip

Real and imaginary parts of the contour point `x + ic` and of its rotation, the signs of the parts of `1/b`, and
the number of steps by `b` that bring a point into the strip `0 < Re w < Re b + Re b⁻¹`. Algebra of the real and
imaginary parts only.
-/

set_option autoImplicit false

namespace Complex.Faddeev

variable {b w : ℂ}

/-- The point `x + ic` of the contour. -/
noncomputable def contour (c x : ℝ) : ℂ := x + c * I

/-- Real part of the contour point. -/
theorem contour_re (c x : ℝ) : (contour c x).re = x := by simp [contour]

/-- Imaginary part of the contour point. -/
theorem contour_im (c x : ℝ) : (contour c x).im = c := by simp [contour]

/-- Real part of `a t` on the contour. -/
theorem re_mul_contour (a : ℂ) (c x : ℝ) : (a * contour c x).re = a.re * x - a.im * c := by
  simp [contour]

/-- The contour avoids `0`. -/
theorem contour_ne_zero {c : ℝ} (hc : 0 < c) (x : ℝ) : contour c x ≠ 0 := fun h => by
  have := congrArg im h; rw [contour_im] at this; simp at this; exact hc.ne' this

/-- Rotated coordinate: the vertical line `Re s = σ` goes to the horizontal line at height `σ` -/
noncomputable def rotated (P s : ℂ) : ℂ := I * s + P.re

/-- The rotated coordinate turns real parts into heights. -/
theorem rotated_im (P s : ℂ) : (rotated P s).im = s.re := by simp [rotated]

/-- Signs of the real and imaginary part of `1/b`. -/
theorem inv_re_pos_im_neg (hb : 0 < b.re) (hi : 0 < b.im) : b ≠ 0 ∧ 0 < b⁻¹.re ∧ b⁻¹.im < 0 := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hn := normSq_pos.2 hb0
  exact ⟨hb0, by rw [inv_re]; positivity, by rw [inv_im]; exact div_neg_of_neg_of_pos (by linarith) hn⟩

/-- `n` steps bring `w` into the strip -/
def InStripAfter (n : ℕ) (b w : ℂ) : Prop := 0 < w.re - n * b.re ∧ w.re - n * b.re < b.re + b⁻¹.re

/-- The number of steps used in the definition is admissible. -/
theorem inStripAfter_ceil (hb : 0 < b.re) (h0 : 0 < w.re) : InStripAfter (⌈w.re / b.re⌉₊ - 1) b w := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hn := normSq_pos.2 hb0
  have hr : 0 < b⁻¹.re := by rw [inv_re]; positivity
  have ht : 0 < w.re / b.re := by positivity
  have h1 : 1 ≤ ⌈w.re / b.re⌉₊ := Nat.one_le_ceil_iff.2 ht
  have h2 := Nat.le_ceil (w.re / b.re)
  have h3 := Nat.ceil_lt_add_one ht.le
  unfold InStripAfter
  rw [Nat.cast_sub h1, Nat.cast_one]
  rw [div_le_iff₀ hb] at h2
  have h4 : ((⌈w.re / b.re⌉₊ : ℝ) - 1) * b.re < w.re := by rw [← lt_div_iff₀ hb]; linarith
  constructor <;> nlinarith

/-- Enough steps lead into the right half plane. -/
theorem exists_steps_left (hb : 0 < b.re) (w : ℂ) : ∃ m : ℕ, 0 < (w + m * b).re := by
  obtain ⟨m, hm⟩ := exists_nat_gt (-w.re / b.re)
  refine ⟨m, ?_⟩
  rw [div_lt_iff₀ hb] at hm; simp; linarith

end Complex.Faddeev
