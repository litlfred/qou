import QOU.Transcendental.MathlibExt.StateHeight.Defs

/-!
# The logarithm of twice the cosine, real part

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 re_heightDer
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- `Re log(2 cos(π(x+ic)/2)) = ½ log(2(cos πx + cosh πc))`. -/
theorem re_heightDer (x c : ℝ) :
    (heightDer (x + c * I)).re = Real.log (2 * (Real.cos (Real.pi * x) + Real.cosh (Real.pi * c))) / 2 := by
  have n : ‖2 * cos (Real.pi * (x + c * I) / 2)‖ ^ 2 = 2 * (Real.cos (Real.pi * x) + Real.cosh (Real.pi * c)) := by
    rw [show (Real.pi * (x + c * I) / 2 : ℂ) = ((Real.pi * x / 2 : ℝ) : ℂ) + ((Real.pi * c / 2 : ℝ) : ℂ) * I by push_cast; ring,
      cos_add_mul_I, ← ofReal_cos, ← ofReal_cosh, ← ofReal_sin, ← ofReal_sinh, ← normSq_eq_norm_sq,
      show ∀ C H S h : ℝ, (2 * (C * H - S * h * I) : ℂ) = ((2 * C * H : ℝ) : ℂ) + ((-(2 * S * h) : ℝ) : ℂ) * I from
        fun C H S h => by push_cast; ring, normSq_add_mul_I]
    have a := Real.cos_two_mul (Real.pi * x / 2)
    have b := Real.cosh_two_mul (Real.pi * c / 2)
    have s := Real.sin_sq_add_cos_sq (Real.pi * x / 2)
    have h := Real.cosh_sq (Real.pi * c / 2)
    rw [show 2 * (Real.pi * x / 2) = Real.pi * x by ring] at a
    rw [show 2 * (Real.pi * c / 2) = Real.pi * c by ring] at b
    rw [a, b]
    linear_combination 4 * Real.sinh (Real.pi * c / 2) ^ 2 * s + (4 * Real.cos (Real.pi * x / 2) ^ 2 - 2) * h
  rw [heightDer, log_re, ← n, Real.log_pow]
  push_cast; ring

end Complex.StateHeight
