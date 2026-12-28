import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# The sign of Re tan on the strip

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 re_tan_neg
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- `Re tan(πz/2) = sin(πx)/(cos(πx) + cosh(πy))` for `z = x + iy`. It is negative for `−1 < x < 0`. -/
theorem re_tan_neg {z : ℂ} (h1 : -1 < z.re) (h2 : z.re < 0) : (tan (Real.pi * z / 2)).re < 0 := by
  have pi := Real.pi_pos
  have e : (Real.pi * z / 2 : ℂ) = ((Real.pi * z.re / 2 : ℝ) : ℂ) + ((Real.pi * z.im / 2 : ℝ) : ℂ) * I := by
    conv_lhs => rw [← re_add_im z]
    push_cast; ring
  have c0 : 0 < Real.cos (Real.pi * z.re / 2) := Real.cos_pos_of_mem_Ioo ⟨by nlinarith, by nlinarith⟩
  have s0 : Real.sin (Real.pi * z.re / 2) < 0 := Real.sin_neg_of_neg_of_neg_pi_lt (by nlinarith) (by nlinarith)
  have ch := Real.cosh_sq (Real.pi * z.im / 2)
  have cp := Real.cosh_pos (Real.pi * z.im / 2)
  rw [tan, e, sin_add_mul_I, cos_add_mul_I, ← ofReal_cos, ← ofReal_cosh, ← ofReal_sin, ← ofReal_sinh]
  generalize Real.cos (Real.pi * z.re / 2) = c at *
  generalize Real.sin (Real.pi * z.re / 2) = s at *
  generalize Real.cosh (Real.pi * z.im / 2) = p at *
  generalize Real.sinh (Real.pi * z.im / 2) = q at *
  rw [show (s * p + c * q * I : ℂ) = ((s * p : ℝ) : ℂ) + ((c * q : ℝ) : ℂ) * I by push_cast; ring,
    show (c * p - s * q * I : ℂ) = ((c * p : ℝ) : ℂ) + ((-(s * q) : ℝ) : ℂ) * I by push_cast; ring, div_re]
  have re : ∀ x y : ℝ, ((x : ℂ) + y * I).re = x := fun x y => by simp
  have im : ∀ x y : ℝ, ((x : ℂ) + y * I).im = y := fun x y => by simp
  have n0 : 0 < normSq (((c * p : ℝ) : ℂ) + ((-(s * q) : ℝ) : ℂ) * I) := by
    rw [normSq_apply, re, im]
    have := mul_pos c0 cp
    exact add_pos_of_pos_of_nonneg (mul_pos this this) (mul_self_nonneg _)
  rw [re, re, im, im, ← add_div, show s * p * (c * p) + c * q * -(s * q) = s * c * (p ^ 2 - q ^ 2) by ring, ch,
    show q ^ 2 + 1 - q ^ 2 = 1 by ring, mul_one]
  exact div_neg_of_neg_of_pos (mul_neg_of_neg_of_pos s0 c0) n0

end Complex.StateHeight
