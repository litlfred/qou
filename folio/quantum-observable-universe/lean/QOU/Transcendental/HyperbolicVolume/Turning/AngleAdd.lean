import QOU.Transcendental.HyperbolicVolume.Turning.HalfPlane

/-!
# Angles add for three directions on one side of a line


Archimedean step: T3 arg_add
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.Turning

/-- Angles add for three directions on the positive side of a line. -/
theorem arg_add {f : ℂ →L[ℝ] ℝ} {x y z : ℂ} (hx : 0 < f x) (hy : 0 < f y) (hz : 0 < f z) :
    arg (y / x) + arg (z / y) = arg (z / x) := by
  have hf : ∀ v : ℂ, ((f 1 - f I * I : ℂ) * v).re = f v := fun v => by
    have h1 : f v = v.re * f 1 + v.im * f I := by
      conv_lhs => rw [← re_add_im v, map_add]
      rw [show (v.re : ℂ) = v.re • (1 : ℂ) by simp, show (v.im : ℂ) * I = v.im • I by simp, map_smul, map_smul,
        smul_eq_mul, smul_eq_mul]
    rw [h1]
    simp
    ring
  rw [← hf] at hx hy hz
  rw [arg_div_of_pos hx hy, arg_div_of_pos hy hz, arg_div_of_pos hx hz]
  ring

end QOU.HyperbolicVolume.Turning
