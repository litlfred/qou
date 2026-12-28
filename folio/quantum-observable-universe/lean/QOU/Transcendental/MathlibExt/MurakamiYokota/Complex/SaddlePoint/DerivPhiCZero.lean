import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.SaddlePoint.AnalyticAtPhiC

/-!
# The saddle point: `deriv_phiC_zero`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `deriv_phiC_zero`
-/

set_option autoImplicit false

open Complex Filter Topology Set

namespace MathlibExt.MurakamiYokota

theorem deriv_phiC_zero : deriv phiC 0 = 0 := by
  have h1 := analyticAt_phiC.differentiableAt.hasDerivAt.ccosh
  have h2 : HasDerivAt (fun u : ℂ => cosh (phiC u)) (sinh 0) 0 := by
    simp only [cosh_phiC]
    exact (Complex.hasDerivAt_cosh 0).sub_const _
  have h3 := h1.unique h2
  rw [Complex.sinh_zero] at h3
  refine (mul_eq_zero.1 h3).resolve_left ?_
  rw [phiC_zero, Complex.sinh_neg, Complex.sinh_mul_I, ← Complex.ofReal_sin,
    Real.sin_pi_div_three]
  have : (0 : ℝ) < √3 / 2 := by positivity
  exact neg_ne_zero.2 (mul_ne_zero (by exact_mod_cast this.ne') I_ne_zero)

end MathlibExt.MurakamiYokota
