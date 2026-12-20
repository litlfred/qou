import QOU.Transcendental.MathlibExt.GaussianThetaSum.JacobiThetaGaussianFunctionalEquation
import Mathlib.NumberTheory.ModularForms.JacobiTheta.TwoVariable

/-!
# `GaussianThetaSum`, step 5 of 9: `hasSum_gaussian_theta`

Split from `QOU.Transcendental.MathlibExt.GaussianThetaSum` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasSum_gaussian_theta
-/

namespace MathlibExt
open Complex Real

/-- **`∑_{n∈ℤ} e^{−a(n−c)²} = √(π/a) · θ₂(−c, iπ/a)`**, as a `HasSum`, for every
`a > 0` and every real shift `c`.

Exact — no asymptotics.  The `n = 0` term of `θ₂(−c, iπ/a)` is `1` and the rest
is `O(e^{−π²/a})`, while `√(π/a) = ∫_ℝ e^{−a(x−c)²} dx`; so this is the precise
statement that replacing the Laplace sum by the Laplace integral costs only an
exponentially small relative error, uniformly in the shift `c`. -/
theorem hasSum_gaussian_theta (a c : ℝ) (ha : 0 < a) :
    HasSum (fun n : ℤ => Complex.exp (-(a : ℂ) * ((n : ℂ) - c) ^ 2))
      (((π / a : ℝ) : ℂ) ^ ((1 : ℂ) / 2) * jacobiTheta₂ (-(c : ℂ)) (Complex.I * π / a)) := by
  have hne : Complex.exp ((a : ℂ) * c ^ 2) ≠ 0 := Complex.exp_ne_zero _
  have h := (hasSum_gaussian_theta_aux a c ha).mul_left (Complex.exp ((a : ℂ) * c ^ 2))⁻¹
  rw [jacobiTheta₂_gaussian_functional_equation a c ha] at h
  have hL : ∀ n : ℤ, (Complex.exp ((a : ℂ) * c ^ 2))⁻¹ *
      (Complex.exp ((a : ℂ) * c ^ 2) * Complex.exp (-(a : ℂ) * ((n : ℂ) - c) ^ 2))
        = Complex.exp (-(a : ℂ) * ((n : ℂ) - c) ^ 2) := by
    intro n; field_simp
  have hR : (Complex.exp ((a : ℂ) * c ^ 2))⁻¹ *
      (((π / a : ℝ) : ℂ) ^ ((1 : ℂ) / 2) * Complex.exp ((a : ℂ) * c ^ 2)
        * jacobiTheta₂ (-(c : ℂ)) (Complex.I * π / a))
      = ((π / a : ℝ) : ℂ) ^ ((1 : ℂ) / 2) * jacobiTheta₂ (-(c : ℂ)) (Complex.I * π / a) := by
    field_simp
  rw [hR] at h
  simpa only [hL] using h
end MathlibExt
