import QOU.Transcendental.MathlibExt.EisensteinHalf.CotLaplace.ExpRayNe

/-!
# The Laplace integral of the cotangent: `norm_cotRay_le`

A step of `CotLaplace`.

Archimedean step: T2 norm_cotRay_le
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)

section

variable {e : ℂ} (hn : ‖e‖ = 1) (he : e.im < 0)

/-- One term of the partial fraction expansion on the ray. -/
noncomputable def cotRay (e : ℂ) (j : ℕ) (s : ℝ) : ℂ :=
  2 * (s * e) / ((2 * Real.pi * (j + 1)) ^ 2 - (s * e) ^ 2)

include hn he in
theorem norm_cotRay_le (j : ℕ) {s : ℝ} (hs : 0 < s) :
    ‖cotRay e j s‖ ≤ 2 / (2 * Real.pi * |e.im|) ^ 2 * (1 / ((j : ℝ) + 1) ^ 2) * s := by
  have hpi := Real.pi_pos
  have h1 : 0 < 2 * Real.pi * ((j : ℝ) + 1) := by positivity
  have h2 := den_lower (e := e) (s := s) h1 hn
  have h3 : 0 < |e.im| := abs_pos.2 he.ne
  push_cast at h2
  rw [cotRay, norm_div, norm_mul, norm_mul, hn, norm_ofNat, norm_real, Real.norm_of_nonneg hs.le,
    mul_one]
  calc _ ≤ 2 * s / (2 * Real.pi * (j + 1) * |e.im|) ^ 2 := by gcongr
    _ = _ := by field_simp

end

end MathlibExt.EisensteinHalf
