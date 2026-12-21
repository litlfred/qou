import QOU.Transcendental.MathlibExt.GaussianThetaSum.JacobiThetaTermGaussian
import Mathlib.NumberTheory.ModularForms.JacobiTheta.TwoVariable

/-!
# `GaussianThetaSum`, step 2 of 9: `im_I_mul_div_pi_pos`

Split from `QOU.Transcendental.MathlibExt.GaussianThetaSum` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 im_I_mul_div_pi_pos
-/

namespace MathlibExt
open Complex Real

/-- `ia/π` lies in the upper half plane for `a > 0`, which is what
`jacobiTheta₂` needs for convergence. -/
theorem im_I_mul_div_pi_pos (a : ℝ) (ha : 0 < a) : 0 < (Complex.I * a / π).im := by
  have hπ : (0:ℝ) < π := Real.pi_pos
  simp [Complex.div_im, Complex.mul_im, Complex.mul_re, Complex.normSq_apply]
  positivity
end MathlibExt
