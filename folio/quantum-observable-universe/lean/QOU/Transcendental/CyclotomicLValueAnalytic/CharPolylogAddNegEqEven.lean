import QOU.Transcendental.CyclotomicLValueAnalytic.CharPolylogEqZetaAddGauss

/-!
# Cyclotomic L-value decomposition, analytic step: `charPolylog_add_neg_eq_even`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

/-- **Parity-restricted inversion, even part.** Adding the inversion at `b` and `-b`, the
character `χ` enters with weight `1 + χ(-1)`, which is `2` for even `χ` and `0` for odd `χ`:
`(K - 1)(Li_n(ψ(b)) + Li_n(ψ(-b))) = 2(K^{1-n} - 1) ζ(n) + 2 Σ_{χ ≠ 1 even} χ(b⁻¹) G(χ, ψ) L(χ⁻¹, n)`.
Since `Li_n(ψ(-b))` is the conjugate of `Li_n(ψ(b))` (`charPolylog_neg`), the left side is
`2(K - 1) Re Li_n(ψ(b))`; for `ψ(x) = e^{2πix/K}` this is the cosine sum, the Clausen value at
odd `n`. -/
theorem charPolylog_add_neg_eq_even [DecidableEq (DirichletCharacter ℂ K)]
    [∀ χ : DirichletCharacter ℂ K, Decidable (χ (-1) = 1)]
    (ψ : AddChar (ZMod K) ℂ) (hψ : ψ.IsPrimitive) {n : ℕ}
    (hn : 2 ≤ n) {b : ZMod K} (hb : IsUnit b) :
    ((K : ℂ) - 1) * (charPolylog ψ n b + charPolylog ψ n (-b)) =
      2 * (((K : ℂ) / (K : ℂ) ^ n - 1) * zetaNat n) +
        2 * ∑ χ ∈ (Finset.univ.erase (1 : DirichletCharacter ℂ K)).filter (fun χ => χ (-1) = 1),
          χ b⁻¹ * (gaussSum χ ψ * charLSeries χ⁻¹ n) := by
  have hnb : IsUnit (-b) := hb.neg
  rw [mul_add, charPolylog_eq_zeta_add_gauss ψ hψ hn hb,
    charPolylog_eq_zeta_add_gauss ψ hψ hn hnb, Finset.sum_filter, Finset.mul_sum]
  have : ∀ χ ∈ Finset.univ.erase (1 : DirichletCharacter ℂ K),
      χ b⁻¹ * (gaussSum χ ψ * charLSeries χ⁻¹ n) + χ (-b)⁻¹ * (gaussSum χ ψ * charLSeries χ⁻¹ n)
        = 2 * (if χ (-1) = 1 then χ b⁻¹ * (gaussSum χ ψ * charLSeries χ⁻¹ n) else 0) := by
    intro χ _
    rw [show ∀ (χ : DirichletCharacter ℂ K) (b : ZMod K), χ (-b)⁻¹ = χ (-1) * χ b⁻¹ from
      fun χ b => by rw [inv_neg, neg_eq_neg_one_mul, map_mul]]
    rcases χ.even_or_odd with h | h
    · have h : χ (-1) = 1 := h
      rw [if_pos h, h]; ring
    · have h : χ (-1) = -1 := h
      have h' : χ (-1) ≠ 1 := by rw [h]; norm_num
      rw [if_neg h', h]; ring
  rw [← Finset.sum_congr rfl this, Finset.sum_add_distrib]
  ring

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
