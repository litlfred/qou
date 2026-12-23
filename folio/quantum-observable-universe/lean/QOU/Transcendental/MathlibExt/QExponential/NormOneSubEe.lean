/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.EePow

/-!
# The `q`-exponential, step 20 of 29: `norm_one_sub_ee`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 norm_one_sub_ee
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

theorem norm_one_sub_ee (θ : ℝ) (m : ℤ) : ‖1 - ee θ‖ = 2 * |Real.sin (Real.pi * (θ - m))| := by
  have h1 : 1 - ee θ = -2 * Complex.I * Complex.sin ((Real.pi * θ : ℝ) : ℂ)
      * Complex.exp ((Real.pi * θ : ℝ) * Complex.I) := by
    have h2 : Complex.exp (-((Real.pi * θ : ℝ) : ℂ) * Complex.I)
        * Complex.exp ((Real.pi * θ : ℝ) * Complex.I) = 1 := by
      rw [← Complex.exp_add, neg_mul, neg_add_cancel, Complex.exp_zero]
    have h3 : ee θ = Complex.exp ((Real.pi * θ : ℝ) * Complex.I) * Complex.exp ((Real.pi * θ : ℝ) * Complex.I) := by
      rw [ee, ← Complex.exp_add]
      congr 1
      push_cast
      ring
    rw [h3, Complex.sin]
    linear_combination -h2 + (Complex.exp (-((Real.pi * θ : ℝ) : ℂ) * Complex.I)
        * Complex.exp ((Real.pi * θ : ℝ) * Complex.I) - Complex.exp ((Real.pi * θ : ℝ) * Complex.I)
        * Complex.exp ((Real.pi * θ : ℝ) * Complex.I)) * Complex.I_sq
  rw [h1, norm_mul, norm_mul, norm_mul, Complex.norm_exp_ofReal_mul_I, Complex.norm_I, norm_neg,
    Complex.norm_ofNat, mul_one, mul_one, ← Complex.ofReal_sin, Complex.norm_real, Real.norm_eq_abs]
  rw [mul_sub, mul_comm Real.pi (m : ℝ), Real.sin_sub_int_mul_pi, abs_mul,
    show |(-1 : ℝ) ^ m| = 1 by rw [← Real.norm_eq_abs, norm_zpow, norm_neg, norm_one, one_zpow], one_mul]

end MathlibExt.QExponential
