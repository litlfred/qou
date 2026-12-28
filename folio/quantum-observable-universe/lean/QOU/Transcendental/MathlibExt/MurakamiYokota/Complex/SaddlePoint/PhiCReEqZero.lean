import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.SaddlePoint.CosRootOfReal

/-!
# The saddle point: `phiC_re_eq_zero`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `phiC_re_eq_zero`
-/

set_option autoImplicit false

open Complex Filter Topology Set

namespace MathlibExt.MurakamiYokota

theorem phiC_re_eq_zero {b : ℝ} (hb : |b| ≤ 1) : (phiC (b * I)).re = 0 := by
  have h1 : Real.cos b ≤ 1 := Real.cos_le_one b
  have h2 : 0 ≤ Real.cos b := by
    refine Real.cos_nonneg_of_mem_Icc ⟨?_, ?_⟩ <;> linarith [abs_le.1 hb, Real.pi_gt_three]
  have hz : (Real.cos b - 1 / 2) ^ 2 ≤ 1 := by nlinarith
  have h := cosRoot_ofReal hz (u := b * I) (by rw [Complex.cosh_mul_I]; push_cast; rfl)
  rw [phiC, neg_re, Complex.log_re, h, Complex.norm_add_mul_I, Real.sq_sqrt (by linarith)]
  simp

end MathlibExt.MurakamiYokota
