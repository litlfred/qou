import QOU.Transcendental.CyclotomicLValueAnalytic.SumOneMulCharPolylog

/-!
# Cyclotomic L-value decomposition, analytic step: `charPolylog_eq_sum_characters`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

/-- **Theorem (`prop:cyclotomic-l-value-decomposition`, inversion).** For `K` prime, `ψ` a
primitive additive character, `n ≥ 2` and `b` a unit of `ZMod K`, character orthogonality
recovers each twisted polylogarithm from the twisted sums:
`(K - 1) Li_n(ψ(b)) = Σ_χ χ(b⁻¹) Σ_a χ(a) Li_n(ψ(a))`. The trivial character contributes
`(K^{1-n} - 1) ζ(n)` (`sum_one_mul_charPolylog`) and every other `χ` contributes
`χ(b⁻¹) G(χ, ψ) L(χ⁻¹, n)` (`sum_char_mul_charPolylog`). -/
theorem charPolylog_eq_sum_characters (ψ : AddChar (ZMod K) ℂ) (n : ℕ) {b : ZMod K}
    (hb : IsUnit b) :
    ((K : ℂ) - 1) * charPolylog ψ n b =
      ∑ χ : DirichletCharacter ℂ K, χ b⁻¹ * ∑ a, χ a * charPolylog ψ n a := by
  haveI : NeZero K := ⟨(Fact.out : K.Prime).ne_zero⟩
  simp_rw [Finset.mul_sum, ← mul_assoc]
  rw [Finset.sum_comm]
  simp_rw [← Finset.sum_mul, DirichletCharacter.sum_char_inv_mul_char_eq ℂ hb,
    ite_mul, zero_mul, Finset.sum_ite_eq Finset.univ b, if_pos (Finset.mem_univ _),
    Nat.totient_prime (Fact.out : K.Prime)]
  rw [Nat.cast_sub (Fact.out : K.Prime).one_le, Nat.cast_one]

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
