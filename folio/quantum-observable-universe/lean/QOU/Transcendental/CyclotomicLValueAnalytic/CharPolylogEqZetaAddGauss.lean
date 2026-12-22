import QOU.Transcendental.CyclotomicLValueAnalytic.CharPolylogEqSumCharacters

/-!
# Cyclotomic L-value decomposition, analytic step: `charPolylog_eq_zeta_add_gauss`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

/-- **Corollary: the explicit Clausen-value formula.** Combining the inversion with the two
twisted-sum evaluations, for primitive `ψ`, `n ≥ 2` and a unit `b`:
`(K - 1) Li_n(ψ(b)) = (K^{1-n} - 1) ζ(n) + Σ_{χ ≠ 1} χ(b⁻¹) G(χ, ψ) L(χ⁻¹, n)`. -/
theorem charPolylog_eq_zeta_add_gauss [DecidableEq (DirichletCharacter ℂ K)]
    (ψ : AddChar (ZMod K) ℂ) (hψ : ψ.IsPrimitive) {n : ℕ}
    (hn : 2 ≤ n) {b : ZMod K} (hb : IsUnit b) :
    ((K : ℂ) - 1) * charPolylog ψ n b =
      ((K : ℂ) / (K : ℂ) ^ n - 1) * zetaNat n +
        ∑ χ ∈ Finset.univ.erase (1 : DirichletCharacter ℂ K),
          χ b⁻¹ * (gaussSum χ ψ * charLSeries χ⁻¹ n) := by
  rw [charPolylog_eq_sum_characters ψ n hb,
    ← Finset.add_sum_erase _ _ (Finset.mem_univ (1 : DirichletCharacter ℂ K))]
  congr 1
  · have hb' : IsUnit b⁻¹ := isUnit_iff_ne_zero.mpr (inv_ne_zero (isUnit_iff_ne_zero.mp hb))
    rw [MulChar.one_apply hb', one_mul]
    exact sum_one_mul_charPolylog ψ hψ hn
  · refine Finset.sum_congr rfl fun χ hχ => ?_
    rw [sum_char_mul_charPolylog χ (Finset.ne_of_mem_erase hχ) ψ hn]

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
