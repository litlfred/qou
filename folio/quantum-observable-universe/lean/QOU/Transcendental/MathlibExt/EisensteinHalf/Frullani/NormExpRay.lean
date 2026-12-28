import QOU.Transcendental.MathlibExt.EisensteinHalf.Voronoi
import Mathlib.MeasureTheory.Integral.Prod
import QOU.Transcendental.MathlibExt.MedianSum.Dual

/-!
# Frullani's integral along a ray: `norm_exp_ray`

A step of `Frullani`.

Archimedean step: T2 norm_exp_ray
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)

theorem norm_exp_ray (a e : ℂ) (s : ℝ) : ‖exp (-(a * e * s))‖ = Real.exp (-((a * e).re * s)) := by
  rw [norm_exp, neg_re, re_mul_ofReal]

end MathlibExt.EisensteinHalf
