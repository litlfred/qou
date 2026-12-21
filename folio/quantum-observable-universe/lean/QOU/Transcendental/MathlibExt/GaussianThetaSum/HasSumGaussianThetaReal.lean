import QOU.Transcendental.MathlibExt.GaussianThetaSum.TsumGaussianTheta
import Mathlib.NumberTheory.ModularForms.JacobiTheta.TwoVariable

/-!
# `GaussianThetaSum`, step 8 of 9: `hasSum_gaussian_theta_real`

Split from `QOU.Transcendental.MathlibExt.GaussianThetaSum` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasSum_gaussian_theta_real
-/

namespace MathlibExt
open Complex Real

/-- The real form: `∑_{n∈ℤ} e^{−a(n−c)²} = √(π/a)·Re θ₂(−c, iπ/a)`, as a
`HasSum` over `ℤ` of nonnegative reals.

(The theta value is in fact real — pairing `n ↔ −n` — but taking the real part
is enough for the Laplace application and avoids that extra argument.) -/
theorem hasSum_gaussian_theta_real (a c : ℝ) (ha : 0 < a) :
    HasSum (fun n : ℤ => Real.exp (-a * ((n : ℝ) - c) ^ 2))
      (Real.sqrt (π / a) * (jacobiTheta₂ (-(c : ℂ)) (Complex.I * π / a)).re) := by
  have hcast : ∀ n : ℤ, Complex.exp (-(a : ℂ) * ((n : ℂ) - c) ^ 2)
      = ((Real.exp (-a * ((n : ℝ) - c) ^ 2) : ℝ) : ℂ) := by
    intro n
    rw [Complex.ofReal_exp]
    congr 1
    push_cast
    ring
  have hpre : ((π / a : ℝ) : ℂ) ^ ((1 : ℂ) / 2) = ((Real.sqrt (π / a) : ℝ) : ℂ) := by
    rw [show ((1:ℂ)/2) = (((1:ℝ)/2 : ℝ) : ℂ) by norm_num]
    rw [← Complex.ofReal_cpow (by positivity)]
    rw [Real.sqrt_eq_rpow]
  have h := Complex.hasSum_re (hasSum_gaussian_theta a c ha)
  simp only [hcast, hpre, Complex.ofReal_re, Complex.mul_re, Complex.ofReal_im,
    zero_mul, sub_zero] at h
  exact h

end MathlibExt
