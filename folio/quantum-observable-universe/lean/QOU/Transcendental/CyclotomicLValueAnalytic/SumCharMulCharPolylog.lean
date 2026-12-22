import QOU.Transcendental.CyclotomicLValueAnalytic.CharLSeriesConvergesTo

/-!
# Cyclotomic L-value decomposition, analytic step: `sum_char_mul_charPolylog`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

/-- **Theorem (`prop:cyclotomic-l-value-decomposition`, analytic step).** For `K` prime, a
nontrivial multiplicative character `χ` and an additive character `ψ` of `ZMod K` with values
in `ℂ`, and `n ≥ 2`:
`Σ_a χ(a) Li_n(ψ(a)) = G(χ, ψ) · L(χ⁻¹, n)`.
It sums the finite core `twisted_char_sum_eq_inv_mul_gaussSum` against `m⁻ⁿ`: for `m` a unit
mod `K` the coefficient is `χ⁻¹(m) G(χ, ψ)`, and for `K ∣ m` it is `0 = χ⁻¹(0)`. -/
theorem sum_char_mul_charPolylog (χ : MulChar (ZMod K) ℂ) (hχ : χ ≠ 1)
    (ψ : AddChar (ZMod K) ℂ) {n : ℕ} (hn : 2 ≤ n) :
    ∑ a, χ a * charPolylog ψ n a = gaussSum χ ψ * charLSeries χ⁻¹ n := by
  have hsum : ∀ a : ZMod K, Summable fun m : ℕ => ψ (a * m) / (m : ℂ) ^ n :=
    fun a => summable_char_div_pow _ (fun m => (AddChar.norm_apply ψ _).le) hn
  simp only [charPolylog, charLSeries]
  rw [← tsum_mul_left]
  simp_rw [← tsum_mul_left]
  rw [← Summable.tsum_finsetSum fun a _ => (hsum a).mul_left (χ a)]
  congr 1
  funext m
  have hcore := twisted_char_sum_eq_inv_mul_gaussSum χ ψ
  by_cases hu : IsUnit (m : ZMod K)
  · have := hcore.1 hu.unit
    simp only [IsUnit.unit_spec] at this
    calc ∑ a, χ a * (ψ (a * m) / (m : ℂ) ^ n)
        = (∑ a, χ a * ψ ((m : ZMod K) * a)) / (m : ℂ) ^ n := by
          rw [Finset.sum_div]; congr 1; funext a; rw [mul_comm a]; ring
      _ = gaussSum χ ψ * (χ⁻¹ (m : ZMod K) / (m : ℂ) ^ n) := by rw [this]; ring
  · have h0 : (m : ZMod K) = 0 := by
      by_contra h; exact hu (Ne.isUnit h)
    have hinv : χ⁻¹ (m : ZMod K) = 0 := MulChar.map_nonunit _ hu
    rw [hinv, zero_div, mul_zero]
    have := hcore.2 hχ
    calc ∑ a, χ a * (ψ (a * m) / (m : ℂ) ^ n)
        = (∑ a, χ a * ψ (0 * a)) / (m : ℂ) ^ n := by
          rw [Finset.sum_div]; congr 1; funext a; rw [h0, mul_zero, zero_mul]; ring
      _ = 0 := by rw [this, zero_div]

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
