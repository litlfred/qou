import QOU.Transcendental.MathlibExt.Dbar.CauchyKernel

/-!
# The Cauchy–Riemann operator is additive

`dbar (f + g - h) = dbar f + dbar g - dbar h` at a point where the three functions are real
differentiable.

Archimedean step: T3 dbar_add_sub

## References
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

namespace MathlibExt.Dbar

/-- `dbar` of `f + g - h`. -/
theorem dbar_add_sub {f g h : ℂ → ℂ} {z : ℂ} (hf : DifferentiableAt ℝ f z)
    (hg : DifferentiableAt ℝ g z) (hh : DifferentiableAt ℝ h z) :
    dbar (fun w => f w + g w - h w) z = dbar f z + dbar g z - dbar h z := by
  have h1 := ((hf.hasFDerivAt.add hg.hasFDerivAt).sub hh.hasFDerivAt).fderiv
  change fderiv ℝ (fun w => f w + g w - h w) z = _ at h1
  simp only [dbar, h1, ContinuousLinearMap.sub_apply, ContinuousLinearMap.add_apply]
  ring

end MathlibExt.Dbar
