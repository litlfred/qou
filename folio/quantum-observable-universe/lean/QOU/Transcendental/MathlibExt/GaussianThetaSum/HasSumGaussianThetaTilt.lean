import QOU.Transcendental.MathlibExt.GaussianThetaSum.HasSumGaussianTheta
import Mathlib.NumberTheory.ModularForms.JacobiTheta.TwoVariable

/-!
# `GaussianThetaSum`, step 6 of 9: `hasSum_gaussian_theta_tilt`

Split from `QOU.Transcendental.MathlibExt.GaussianThetaSum` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasSum_gaussian_theta_tilt
-/

namespace MathlibExt
open Complex Real

/-- **The tilted sum — every Gaussian moment at once.**

`∑_{n∈ℤ} e^{−a(n−c)² + t(n−c)} = e^{t²/4a}·√(π/a)·θ₂(−(c + t/2a), iπ/a)`.

Completing the square is a shift of `c` by `t/2a`, so this is `hasSum_gaussian_theta`
with no new analytic input.  It is the moment generating function of the discrete
Gaussian: the `m`-th `t`-derivative at `0` is `∑_k (k−c)^m e^{−a(k−c)²}`, and the
`e^{t²/4a}·√(π/a)` prefactor is exactly the CONTINUUM generating function
`∫_ℝ e^{−ax²+tx} dx`.  The entire discrete-vs-continuum discrepancy, at every
moment, is therefore the single factor `θ₂(−(c + t/2a), iπ/a) = 1 + O(e^{−π²/a})`,
uniformly in `c` and `t`.

That is the sense in which the cubic-and-higher remainder of a Laplace potential
cannot produce a polynomial correction: it enters only through moments, and the
moments are exponentially faithful.  (The differentiation step itself is not
formalised here — see the file header.) -/
theorem hasSum_gaussian_theta_tilt (a c t : ℝ) (ha : 0 < a) :
    HasSum (fun n : ℤ => Complex.exp (-(a : ℂ) * ((n : ℂ) - c) ^ 2
        + (t : ℂ) * ((n : ℂ) - c)))
      (Complex.exp ((t : ℂ) ^ 2 / (4 * a)) * ((π / a : ℝ) : ℂ) ^ ((1 : ℂ) / 2)
        * jacobiTheta₂ (-((c + t / (2 * a) : ℝ) : ℂ)) (Complex.I * π / a)) := by
  have haC : (a : ℂ) ≠ 0 := by exact_mod_cast ha.ne'
  have h := (hasSum_gaussian_theta a (c + t / (2 * a)) ha).mul_left
    (Complex.exp ((t : ℂ) ^ 2 / (4 * a)))
  have hsq : ∀ n : ℤ, Complex.exp ((t : ℂ) ^ 2 / (4 * a)) *
      Complex.exp (-(a : ℂ) * ((n : ℂ) - ((c + t / (2 * a) : ℝ) : ℂ)) ^ 2)
        = Complex.exp (-(a : ℂ) * ((n : ℂ) - c) ^ 2 + (t : ℂ) * ((n : ℂ) - c)) := by
    intro n
    rw [← Complex.exp_add]
    congr 1
    push_cast
    field_simp
    ring
  simpa only [hsq, mul_assoc] using h
end MathlibExt
