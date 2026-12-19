import QOU.Transcendental.CyclotomicLValueAnalytic.SumCharPolylog

/-!
# Cyclotomic L-value decomposition, analytic step: `sum_one_mul_charPolylog`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

/-- **The trivial-character term.** For a primitive `ψ`, the sum of `Li_n(ψ(a))` over the units
`a` (the trivial character's support) is `(K^{1-n} - 1) ζ(n)`. -/
theorem sum_one_mul_charPolylog (ψ : AddChar (ZMod K) ℂ) (hψ : ψ.IsPrimitive) {n : ℕ}
    (hn : 2 ≤ n) :
    ∑ a, (1 : MulChar (ZMod K) ℂ) a * charPolylog ψ n a =
      ((K : ℂ) / (K : ℂ) ^ n - 1) * zetaNat n := by
  have hsplit : ∀ a : ZMod K, charPolylog ψ n a =
      (1 : MulChar (ZMod K) ℂ) a * charPolylog ψ n a +
        if a = 0 then charPolylog ψ n a else 0 := by
    intro a
    by_cases ha : a = 0
    · subst ha; simp
    · simp [ha, MulChar.one_apply (Ne.isUnit ha)]
  have htot := sum_charPolylog ψ hψ hn
  rw [Finset.sum_congr rfl fun a _ => hsplit a, Finset.sum_add_distrib,
    Finset.sum_ite_eq' Finset.univ (0 : ZMod K), if_pos (Finset.mem_univ _),
    charPolylog_zero] at htot
  linear_combination htot

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
