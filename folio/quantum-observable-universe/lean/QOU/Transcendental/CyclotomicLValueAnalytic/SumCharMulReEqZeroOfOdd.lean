import QOU.Transcendental.CyclotomicLValueAnalytic.SumCharMulImEqZeroOfEven

/-!
# Cyclotomic L-value decomposition, analytic step: `sum_char_mul_re_eq_zero_of_odd`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

theorem sum_char_mul_re_eq_zero_of_odd (χ : MulChar (ZMod K) ℂ) (hχ : χ (-1) = -1)
    (ψ : AddChar (ZMod K) ℂ) (n : ℕ) :
    ∑ a, χ a * ((charPolylog ψ n a).re : ℂ) = 0 := by
  have h : ∑ a, χ a * ((charPolylog ψ n a).re : ℂ) =
      ∑ a, χ (-a) * ((charPolylog ψ n (-a)).re : ℂ) :=
    (Fintype.sum_equiv (Equiv.neg _) _ _ fun a => rfl).symm
  have hneg : ∀ a, χ (-a) * ((charPolylog ψ n (-a)).re : ℂ) =
      -(χ a * ((charPolylog ψ n a).re : ℂ)) := by
    intro a
    rw [charPolylog_neg, Complex.conj_re, neg_eq_neg_one_mul a, map_mul, hχ]
    ring
  simp_rw [hneg, Finset.sum_neg_distrib] at h
  linear_combination h / 2

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
