import QOU.Transcendental.MathlibExt.EisensteinHalf.Frullani.NormExpRay

/-!
# Frullani's integral along a ray: `integral_exp_ray`

A step of `Frullani`.

Archimedean step: T2 integral_exp_ray
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)

theorem integral_exp_ray {w : ℂ} (hw : 0 < w.re) :
    IntegrableOn (fun s : ℝ => exp (-(w * s))) (Ioi 0) ∧
      ∫ s in Ioi (0 : ℝ), exp (-(w * s)) = 1 / w := by
  constructor
  · refine (integrableOn_exp_mul_complex_Ioi (a := -w) (by simpa using hw) 0).congr_fun
      (fun s _ => ?_) measurableSet_Ioi
    simp only [neg_mul]
  · simpa using integral_pow_mul_exp hw 0

end MathlibExt.EisensteinHalf
