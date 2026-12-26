import Mathlib.Data.Complex.Basic
import Mathlib.Data.Real.Archimedean
import Mathlib.Tactic

/-!
# Points that are not poles of the Faddeev function

The poles are the points `−(m b⁻¹ + n b)`, `m, n ≥ 0`. All but `0` have real part at most
`−min(Re b, Re b⁻¹)`.
-/

set_option autoImplicit false

namespace Complex.Faddeev

/-- A point `w` with `Re w > −min(Re b, Re b⁻¹)`, `Re w ≠ 0`, is not a pole. -/
theorem not_pole {b w : ℂ} (hb : 0 < b.re) (h0 : -b.re < w.re) (h1 : -b⁻¹.re < w.re)
    (h2 : w.re ≠ 0) (m n : ℕ) : w * b ≠ -(m + n * (b * b)) := by
  intro h
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have h3 : w = -(m * b⁻¹ + n * b) := by
    have h4 := mul_inv_cancel₀ hb0
    linear_combination b⁻¹ * h - (w + n * b) * h4
  have h4 : w.re = -(m * b⁻¹.re + n * b.re) := by rw [h3]; simp
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · rcases Nat.eq_zero_or_pos n with rfl | hn
    · exact h2 (by rw [h4]; simp)
    · have : (1 : ℝ) ≤ n := by exact_mod_cast hn
      push_cast at h4; nlinarith
  · have : (1 : ℝ) ≤ m := by exact_mod_cast hm
    have : 0 ≤ (n : ℝ) * b.re := by positivity
    nlinarith

end Complex.Faddeev
