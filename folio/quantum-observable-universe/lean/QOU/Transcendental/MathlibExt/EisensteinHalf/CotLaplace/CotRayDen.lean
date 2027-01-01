import QOU.Transcendental.MathlibExt.EisensteinHalf.CotLaplace.NormCotRayLe

/-!
# The Laplace integral of the cotangent: `cotRay_den`

A step of `CotLaplace`.

Archimedean step: T2 cotRay_den
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)

section

variable {e : ℂ} (hn : ‖e‖ = 1) (he : e.im < 0)

include hn he in
theorem cotRay_den (j : ℕ) (s : ℝ) : ((2 * Real.pi * (j + 1)) ^ 2 - (s * e) ^ 2 : ℂ) ≠ 0 := by
  have hpi := Real.pi_pos
  have h1 : 0 < 2 * Real.pi * ((j : ℝ) + 1) := by positivity
  have h2 := den_lower (e := e) (s := s) h1 hn
  have h3 : 0 < |e.im| := abs_pos.2 he.ne
  push_cast at h2
  exact norm_pos_iff.1 (lt_of_lt_of_le (by positivity) h2)

end

end MathlibExt.EisensteinHalf
