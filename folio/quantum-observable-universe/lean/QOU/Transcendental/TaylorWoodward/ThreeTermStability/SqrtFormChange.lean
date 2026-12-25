/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.ThreeTermStability.SqrtFormAdd

set_option autoImplicit false

/-!
# Stability of an oscillating three-term recurrence: `sqrt_form_change`
-/

namespace MathlibExt.ThreeTerm

variable {a κ x y : ℝ}

/-- the effect of a small change of `a` -/
theorem sqrt_form_change {b η : ℝ} (h : |a| ≤ κ) (hκ : κ < 1) (hab : |b - a| ≤ η) :
    √(form b x y) ≤ (1 + η / (1 - κ)) * √(form a x y) := by
  have hη : 0 ≤ η := (abs_nonneg _).trans hab
  have hd : 0 < 1 - κ := by linarith
  have h0 := form_nonneg (x := x) (y := y) h hκ.le
  have h1 := le_form (x := x) (y := y) h
  have h2 : form b x y ≤ form a x y + η * (x ^ 2 + y ^ 2) := by
    have h3 := abs_le.1 hab
    have : form b x y = form a x y - 2 * (b - a) * (x * y) := by unfold form; ring
    rw [this]
    have h4 : |2 * (x * y)| ≤ x ^ 2 + y ^ 2 := by
      rw [abs_le]; constructor <;> nlinarith [sq_nonneg (x - y), sq_nonneg (x + y)]
    have h5 : |(b - a) * (2 * (x * y))| ≤ η * (x ^ 2 + y ^ 2) := by
      rw [abs_mul]; exact mul_le_mul hab h4 (abs_nonneg _) hη
    have := (abs_le.1 h5).1
    linarith
  have h3 : x ^ 2 + y ^ 2 ≤ form a x y / (1 - κ) := by rw [le_div_iff₀ hd]; linarith
  have h4 : form b x y ≤ (1 + η / (1 - κ)) * form a x y := by
    calc _ ≤ form a x y + η * (form a x y / (1 - κ)) :=
          h2.trans (by gcongr)
      _ = _ := by ring
  have hc : 1 ≤ 1 + η / (1 - κ) := by have := div_nonneg hη hd.le; linarith
  refine Real.sqrt_le_iff.2 ⟨by positivity, h4.trans ?_⟩
  rw [mul_pow, Real.sq_sqrt h0]
  exact mul_le_mul_of_nonneg_right (by nlinarith) h0

end MathlibExt.ThreeTerm
