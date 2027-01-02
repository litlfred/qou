import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.SaddlePoint.PhiCZero

/-!
# The saddle point: `analyticAt_phiC`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `analyticAt_phiC`
-/

set_option autoImplicit false

open Complex Filter Topology Set

namespace MathlibExt.MurakamiYokota

theorem analyticAt_phiC : AnalyticAt ℂ phiC 0 := by
  have hz : AnalyticAt ℂ (fun u : ℂ => cosh u - 1 / 2) 0 :=
    (Complex.differentiable_cosh.analyticAt 0).sub analyticAt_const
  have h1 : AnalyticAt ℂ (fun u : ℂ => (1 - (cosh u - 1 / 2) ^ 2) ^ (1 / 2 : ℂ)) 0 := by
    refine (analyticAt_const.sub (hz.pow 2)).cpow analyticAt_const ?_
    left; simp; norm_num
  refine ((hz.add (analyticAt_const.mul h1)).clog ?_).neg
  change cosRoot 0 ∈ slitPlane
  rw [cosRoot_zero]
  left
  rw [Complex.exp_ofReal_mul_I_re, Real.cos_pi_div_three]; norm_num

end MathlibExt.MurakamiYokota
