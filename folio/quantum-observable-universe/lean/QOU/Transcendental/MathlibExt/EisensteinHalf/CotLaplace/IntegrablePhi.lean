import QOU.Transcendental.MathlibExt.EisensteinHalf.CotLaplace.NormExpMulLe

/-!
# The Laplace integral of the cotangent: `integrable_phi`

A step of `CotLaplace`.

Archimedean step: T2 integrable_phi
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)

section

variable {e : ℂ} (hn : ‖e‖ = 1) (he : e.im < 0)

include hn he in
theorem integrable_phi {A : ℂ} (hA : 0 < (A * e).re) :
    IntegrableOn (fun s : ℝ => exp (-(A * e * s)) * phi (s * e) * e) (Ioi 0) := by
  refine ((integrable_pow_mul_exp hA 1).const_mul
    (2 / (2 * Real.pi * |e.im|) ^ 2 * (∑' j : ℕ, 1 / ((j : ℝ) + 1) ^ 2))).mono' ?_ ?_
  · exact ContinuousOn.aestronglyMeasurable (((by fun_prop : Continuous fun s : ℝ =>
      exp (-(A * e * s))).continuousOn.mul (continuousOn_phi_ray he)).mul continuousOn_const)
      measurableSet_Ioi
  · exact (ae_restrict_mem measurableSet_Ioi).mono fun s hs =>
      norm_exp_mul_le hn (norm_phi_le hn he hs)

end

end MathlibExt.EisensteinHalf
