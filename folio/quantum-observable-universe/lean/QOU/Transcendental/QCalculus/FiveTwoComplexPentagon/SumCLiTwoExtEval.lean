import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.SumCLiTwoExtOfBranch

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `sum_cLiTwoExt_eval`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Reflection
open FiveTwoRogersReflection

/-- **Route 58's chain, end to end.**

    2·Σ Li₂(yⱼ) = 2π²/3 − (iπ/2)·(log A₃ − log B₃ + log b − log a)
                  − (2/3)·Σ log²yⱼ + (2πi/3)·Σ εⱼ·log yⱼ

The left side is twice the sum rule's `A`. The right side has **no dilogarithm in
it at all** — only `π²` and logarithms of the roots. Everything on the way here is
proved: the two pentagon instances are `pentagonSum_eq_pi_sq_div_two`, the four
evaluations are the one-log forms, and the bridge is the branch equations.

⚠ The inputs that remain are the two pentagon values (theorems), the branch
equations (`hε`), and — to turn the right side into `−π²/6 − ½log²y₃ +
(2/3)(θ−π)²` — the root-data facts `|y₁|²y₃ = 1`, `y₂ = conj y₁`, and
`arg A₃ = (π − arg y₁)/3` (`saddle_clog_cube_of_roots`). None of the latter is
discharged here.

**The 5₂ sum rule is PROVED**: `FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms. -/
theorem sum_cLiTwoExt_eval {a b c A3 B3 e₁ e₂ e₃ : ℂ}
    (P1 : cRogersL c + cRogersL a + cRogersL A3 + cRogersL (1 - b⁻¹) + cRogersL A3⁻¹
      = ((Real.pi ^ 2 / 2 : ℝ) : ℂ))
    (P2 : cRogersL c + cRogersL b + cRogersL B3 + cRogersL (1 - a⁻¹) + cRogersL B3⁻¹
      = ((Real.pi ^ 2 / 2 : ℝ) : ℂ))
    (hA3 : 0 < A3.im) (hB3 : B3.im < 0) (ha : 0 < a.im) (hb : b.im < 0)
    (h₁ : 2 * Complex.log a - 3 * Complex.log (1 - a)
      = 2 * (Real.pi : ℂ) * Complex.I * e₁)
    (h₂ : 2 * Complex.log b - 3 * Complex.log (1 - b)
      = 2 * (Real.pi : ℂ) * Complex.I * e₂)
    (h₃ : 2 * Complex.log c - 3 * Complex.log (1 - c)
      = 2 * (Real.pi : ℂ) * Complex.I * e₃) :
    2 * (cLiTwoExt a + cLiTwoExt b + cLiTwoExt c)
      = ((2 * Real.pi ^ 2 / 3 : ℝ) : ℂ)
        - ((Real.pi : ℂ) * Complex.I / 2)
          * (Complex.log A3 - Complex.log B3 + Complex.log b - Complex.log a)
        - (2 / 3) * (Complex.log a ^ 2 + Complex.log b ^ 2 + Complex.log c ^ 2)
        + (2 * (Real.pi : ℂ) * Complex.I / 3)
          * (e₁ * Complex.log a + e₂ * Complex.log b + e₃ * Complex.log c) := by
  have h := saddle_sum_cRogersL P1 P2 hA3 hB3 ha hb
  have k := sum_cLiTwoExt_of_branch h₁ h₂ h₃
  linear_combination k + h

end Reflection
end QOU.QBeta.FiveTwoComplexPentagon
