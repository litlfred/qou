import QOU.Transcendental.MathlibExt.TwoLevelSummation.Phi.MidCoeffEq

/-!
# The `q`-Borel transform of the square of the `q`-Euler series

`phi q ξ = Σ q^(-n²) ξ^(2n) (qⁿ + ξ)/(qⁿ - ξ)`; near the origin it is the power series with the coefficients
`borelCoeff`.

Archimedean step: T2 borelTerm_eq
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology LaplaceKernel

theorem borelTerm_eq (ℓ u : ℂ) (n : ℕ) : borelTerm ℓ u n = phiTerm (Complex.exp ℓ ^ 2)
    (Complex.exp u) n := by
  have h := pow_ne_zero n (pow_ne_zero 2 (Complex.exp_ne_zero ℓ))
  set q := Complex.exp ℓ ^ 2 with hq
  have e : phiTerm q (Complex.exp u) n = (q ^ n ^ 2)⁻¹ * Complex.exp u ^ (2 * n) *
      ((1 + Complex.exp u / q ^ n) / (1 - Complex.exp u / q ^ n)) := by
    rw [phiTerm, ← mul_div_mul_left (1 + Complex.exp u / q ^ n) (1 - Complex.exp u / q ^ n) h,
        mul_add, mul_sub,
      mul_one, mul_div_cancel₀ _ h]
  rw [e, hq, borelTerm, cay, Complex.exp_sub, Complex.exp_nat_mul, ← pow_mul, ← pow_mul,
      div_eq_mul_inv (1 + _),
    mul_assoc]

end MathlibExt.TwoLevel
