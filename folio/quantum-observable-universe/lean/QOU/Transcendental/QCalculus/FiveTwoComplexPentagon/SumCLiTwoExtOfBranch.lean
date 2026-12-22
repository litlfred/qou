import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.SumCLiTwoExtEqSumCRogersLSub

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `sum_cLiTwoExt_of_branch`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Reflection
open FiveTwoRogersReflection

/-- **`A` from the orbit sum and the branch data**, with no dilogarithm on the
right beyond the orbit sum itself:

    2·Σ Li₂(yⱼ) = 2·Σ L(yⱼ) − (2/3)·Σ log²yⱼ + (2πi/3)·Σ εⱼ·log yⱼ

Combined with `saddle_sum_cRogersL` this expresses `A` in **logarithms and `π²`
alone** — which is Route 58's chain, end to end, modulo the branch equations
themselves. -/
theorem sum_cLiTwoExt_of_branch {a b c e₁ e₂ e₃ : ℂ}
    (h₁ : 2 * Complex.log a - 3 * Complex.log (1 - a)
      = 2 * (Real.pi : ℂ) * Complex.I * e₁)
    (h₂ : 2 * Complex.log b - 3 * Complex.log (1 - b)
      = 2 * (Real.pi : ℂ) * Complex.I * e₂)
    (h₃ : 2 * Complex.log c - 3 * Complex.log (1 - c)
      = 2 * (Real.pi : ℂ) * Complex.I * e₃) :
    2 * (cLiTwoExt a + cLiTwoExt b + cLiTwoExt c)
      = 2 * (cRogersL a + cRogersL b + cRogersL c)
        - (2 / 3) * (Complex.log a ^ 2 + Complex.log b ^ 2 + Complex.log c ^ 2)
        + (2 * (Real.pi : ℂ) * Complex.I / 3)
          * (e₁ * Complex.log a + e₂ * Complex.log b + e₃ * Complex.log c) := by
  have hbridge := sum_cLiTwoExt_eq_sum_cRogersL_sub (a := a) (b := b) (c := c)
  have hll := sum_log_mul_log_one_sub h₁ h₂ h₃
  linear_combination 2 * hbridge + (-1 : ℂ) * hll

end Reflection
end QOU.QBeta.FiveTwoComplexPentagon
