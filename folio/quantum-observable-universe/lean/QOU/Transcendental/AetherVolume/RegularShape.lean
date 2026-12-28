import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The shape of the regular ideal tetrahedron is an aether root at loop value 1

* `shape_tetrahedron`: `e^{iπ/3}` is a root of `x² - d x + 1` at `d = 1`. At `d = 0` the root is `i`, and four cells of that shape make the regular ideal
  octahedron.

Archimedean step: T3 `shape_tetrahedron`
-/

set_option autoImplicit false

namespace QOU.AetherVolume

/-- **The regular tetrahedron belongs to loop value 1.** -/
theorem shape_tetrahedron : Complex.exp (Real.pi / 3 * Complex.I) ^ 2 - ((1 : ℝ) : ℂ) * Complex.exp (Real.pi / 3 * Complex.I) + 1 = 0 := by
  have h3 : Complex.exp (Real.pi / 3 * Complex.I) = 1 / 2 + (Real.sqrt 3 / 2 : ℝ) * Complex.I := by
    rw [Complex.exp_mul_I]
    have a : Complex.cos (Real.pi / 3) = ((1 / 2 : ℝ) : ℂ) := by rw [← Real.cos_pi_div_three]; push_cast; rfl
    have b : Complex.sin (Real.pi / 3) = ((Real.sqrt 3 / 2 : ℝ) : ℂ) := by rw [← Real.sin_pi_div_three]; push_cast; rfl
    rw [a, b]; push_cast; ring
  have s : ((Real.sqrt 3 : ℝ) : ℂ) ^ 2 = 3 := by rw [← Complex.ofReal_pow, Real.sq_sqrt (by norm_num)]; norm_num
  rw [h3]; push_cast
  linear_combination (Complex.I ^ 2 / 4) * s + (3 / 4) * Complex.I_sq

end QOU.AetherVolume
