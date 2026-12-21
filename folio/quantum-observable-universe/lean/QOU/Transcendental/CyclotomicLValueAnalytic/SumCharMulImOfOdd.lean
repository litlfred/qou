import QOU.Transcendental.CyclotomicLValueAnalytic.SumCharMulReOfEven

/-!
# Cyclotomic L-value decomposition, analytic step: `sum_char_mul_im_of_odd`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

/-- **Clausen form, odd characters.** For `χ` odd, only the imaginary (sine) parts survive:
`i · Σ_a χ(a) Im Li_n(ψ(a)) = G(χ, ψ) L(χ⁻¹, n)`. With `ψ(x) = e^{2πix/K}` and `n` even, the
imaginary part is `Cl_n(2πa/K)`, the displayed formula with `ε_n = i`. -/
theorem sum_char_mul_im_of_odd (χ : MulChar (ZMod K) ℂ) (hχ : χ (-1) = -1)
    (ψ : AddChar (ZMod K) ℂ) {n : ℕ} (hn : 2 ≤ n) :
    Complex.I * ∑ a, χ a * ((charPolylog ψ n a).im : ℂ) = gaussSum χ ψ * charLSeries χ⁻¹ n := by
  have hχ1 : χ ≠ 1 := by
    rintro rfl
    rw [MulChar.one_apply isUnit_one.neg] at hχ
    have h2 : (2 : ℂ) = 0 := by linear_combination hχ
    norm_num at h2
  rw [← sum_char_mul_charPolylog χ hχ1 ψ hn]
  have hre := sum_char_mul_re_eq_zero_of_odd χ hχ ψ n
  have : ∀ a, χ a * charPolylog ψ n a =
      χ a * ((charPolylog ψ n a).re : ℂ) + Complex.I * (χ a * ((charPolylog ψ n a).im : ℂ)) := by
    intro a; conv_lhs => rw [← Complex.re_add_im (charPolylog ψ n a)]
    ring
  simp_rw [this, Finset.sum_add_distrib, ← Finset.mul_sum, hre, zero_add]

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
