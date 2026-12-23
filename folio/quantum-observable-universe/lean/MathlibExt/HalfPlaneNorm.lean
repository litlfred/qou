import Mathlib.Analysis.Complex.Basic

/-!
# The norm on a right half-plane

Two elementary facts for `Re s ≥ a > 0`. Bean qou-pddf.
-/

set_option autoImplicit false

namespace PerronSum

open Complex

/-- On `Re s ≥ a` the norm dominates a multiple of `1 + |Im s|`. -/
theorem norm_ge {a : ℝ} (ha : 0 < a) {s : ℂ} (hs : a ≤ s.re) :
    a / (1 + a) * (1 + |s.im|) ≤ ‖s‖ := by
  have h1 := (le_abs_self _).trans (abs_re_le_norm s)
  have h2 := abs_im_le_norm s
  rw [div_mul_eq_mul_div, div_le_iff₀ (by linarith)]
  nlinarith [abs_nonneg s.im]

/-- Neither `s` nor `s + 1` vanishes on the right half-plane. -/
theorem ne_zero_of_re {a : ℝ} (ha : 0 < a) {s : ℂ} (hs : a ≤ s.re) : s ≠ 0 ∧ s + 1 ≠ 0 :=
  ⟨fun h => by simp [h] at hs; linarith, fun h => by
    have := congrArg re h; simp at this; linarith⟩

end PerronSum
