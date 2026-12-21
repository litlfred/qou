import QOU.Transcendental.CyclotomicLValueAnalytic.CharPolylogAddNegEqEven

/-!
# Cyclotomic L-value decomposition, analytic step: `charPolylog_sub_neg_eq_odd`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

/-- **Parity-restricted inversion, odd part.** Subtracting, `χ` enters with weight
`1 - χ(-1)`: only odd characters survive and the trivial-character `ζ(n)` term cancels.
The left side is `2i(K - 1) Im Li_n(ψ(b))`, the sine sum, which is the Clausen value at even
`n`. -/
theorem charPolylog_sub_neg_eq_odd [DecidableEq (DirichletCharacter ℂ K)]
    [∀ χ : DirichletCharacter ℂ K, Decidable (χ (-1) = -1)]
    (ψ : AddChar (ZMod K) ℂ) (hψ : ψ.IsPrimitive) {n : ℕ}
    (hn : 2 ≤ n) {b : ZMod K} (hb : IsUnit b) :
    ((K : ℂ) - 1) * (charPolylog ψ n b - charPolylog ψ n (-b)) =
      2 * ∑ χ ∈ (Finset.univ.erase (1 : DirichletCharacter ℂ K)).filter (fun χ => χ (-1) = -1),
          χ b⁻¹ * (gaussSum χ ψ * charLSeries χ⁻¹ n) := by
  have hnb : IsUnit (-b) := hb.neg
  rw [mul_sub, charPolylog_eq_zeta_add_gauss ψ hψ hn hb,
    charPolylog_eq_zeta_add_gauss ψ hψ hn hnb, Finset.sum_filter, Finset.mul_sum]
  have : ∀ χ ∈ Finset.univ.erase (1 : DirichletCharacter ℂ K),
      χ b⁻¹ * (gaussSum χ ψ * charLSeries χ⁻¹ n) - χ (-b)⁻¹ * (gaussSum χ ψ * charLSeries χ⁻¹ n)
        = 2 * (if χ (-1) = -1 then χ b⁻¹ * (gaussSum χ ψ * charLSeries χ⁻¹ n) else 0) := by
    intro χ _
    rw [show ∀ (χ : DirichletCharacter ℂ K) (b : ZMod K), χ (-b)⁻¹ = χ (-1) * χ b⁻¹ from
      fun χ b => by rw [inv_neg, neg_eq_neg_one_mul, map_mul]]
    rcases χ.even_or_odd with h | h
    · have h : χ (-1) = 1 := h
      have h' : χ (-1) ≠ -1 := by rw [h]; norm_num
      rw [if_neg h', h]; ring
    · have h : χ (-1) = -1 := h
      rw [if_pos h, h]; ring
  rw [← Finset.sum_congr rfl this, Finset.sum_sub_distrib]
  ring

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
