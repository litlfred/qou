import QOU.Transcendental.MathlibExt.GaussianThetaSum.HasSumGaussianThetaTilt
import Mathlib.NumberTheory.ModularForms.JacobiTheta.TwoVariable

/-!
# `GaussianThetaSum`, step 7 of 9: `tsum_gaussian_theta`

Split from `QOU.Transcendental.MathlibExt.GaussianThetaSum` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 tsum_gaussian_theta
-/

namespace MathlibExt
open Complex Real

/-- The `tsum` form of `hasSum_gaussian_theta`. -/
theorem tsum_gaussian_theta (a c : ℝ) (ha : 0 < a) :
    ∑' n : ℤ, Complex.exp (-(a : ℂ) * ((n : ℂ) - c) ^ 2)
      = ((π / a : ℝ) : ℂ) ^ ((1 : ℂ) / 2) * jacobiTheta₂ (-(c : ℂ)) (Complex.I * π / a) :=
  (hasSum_gaussian_theta a c ha).tsum_eq
end MathlibExt
