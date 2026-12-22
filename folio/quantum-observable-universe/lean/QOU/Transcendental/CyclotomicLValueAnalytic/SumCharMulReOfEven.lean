import QOU.Transcendental.CyclotomicLValueAnalytic.SumCharMulReEqZeroOfOdd

/-!
# Cyclotomic L-value decomposition, analytic step: `sum_char_mul_re_of_even`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

/-- **Clausen form, even characters.** For `χ ≠ 1` even, only the real (cosine) parts survive:
`Σ_a χ(a) Re Li_n(ψ(a)) = G(χ, ψ) L(χ⁻¹, n)`. With `ψ(x) = e^{2πix/K}` and `n` odd, the real
part is `Cl_n(2πa/K)`, the displayed formula with `ε_n = 1`. -/
theorem sum_char_mul_re_of_even (χ : MulChar (ZMod K) ℂ) (hχ1 : χ ≠ 1) (hχ : χ (-1) = 1)
    (ψ : AddChar (ZMod K) ℂ) {n : ℕ} (hn : 2 ≤ n) :
    ∑ a, χ a * ((charPolylog ψ n a).re : ℂ) = gaussSum χ ψ * charLSeries χ⁻¹ n := by
  rw [← sum_char_mul_charPolylog χ hχ1 ψ hn]
  have him := sum_char_mul_im_eq_zero_of_even χ hχ ψ n
  have : ∀ a, χ a * charPolylog ψ n a =
      χ a * ((charPolylog ψ n a).re : ℂ) + Complex.I * (χ a * ((charPolylog ψ n a).im : ℂ)) := by
    intro a; conv_lhs => rw [← Complex.re_add_im (charPolylog ψ n a)]
    ring
  simp_rw [this, Finset.sum_add_distrib, ← Finset.mul_sum, him, mul_zero, add_zero]

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
