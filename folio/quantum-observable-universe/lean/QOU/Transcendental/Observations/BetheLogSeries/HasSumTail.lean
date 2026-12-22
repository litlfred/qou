import QOU.Transcendental.Observations.BetheLogSeries
import QOU.Transcendental.Observations.BetheLogSeries.TermwiseOnEps

/-!
# 1S Bethe-log series: `hasSum_tail`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T2 hasSum_tail
-/

namespace QOU.Observations.BetheLogSeries

open Finset Real intervalIntegral

/-- The tail on `[ε, 1]`: `Σ_{k≥1} ∫_ε^1 g_k = ∫_ε^1 g_1 + ∫_ε^1 Σ_{k≥2} g_k`. -/
theorem hasSum_tail {ε : ℝ} (hε : 0 < ε) (hε1 : ε ≤ 1) :
    HasSum (fun n : ℕ => ∫ y in ε..1, gq (n + 1) y)
      ((∫ y in ε..1, gq 1 y) + ∫ y in ε..1, ∑' n, f1S n y) := by
  have gq_succ_succ_eq : ∀ (n : ℕ) {y : ℝ} (h0 : 0 ≤ y) (h1 : y < 1), gq (n + 2) y = f1S n y := by
      intro n y h0 h1
      have a : 0 < 1 + y := by linarith
      have b : 0 < 1 - y := by linarith
      have c : (n : ℝ) + 2 - y ≠ 0 := by have := (Nat.cast_nonneg n : (0:ℝ) ≤ n); linarith
      have d : 1 - y ^ 2 ≠ 0 := by nlinarith
      unfold gq f1S qq
      simp only [div_pow, ← pow_mul]
      push_cast
      field_simp
      ring

  have ae_ne_one : ∀ᵐ x : ℝ, x ≠ 1 := by
      rw [MeasureTheory.ae_iff]; simp
  have e : ∀ n : ℕ, ∫ y in ε..1, gq (n + 1 + 1) y = ∫ y in ε..1, f1S n y := by
    intro n
    refine integral_congr_ae ?_
    filter_upwards [ae_ne_one] with x hx hxI
    rw [Set.uIoc_of_le hε1] at hxI
    exact gq_succ_succ_eq n (by linarith [hxI.1]) (lt_of_le_of_ne hxI.2 hx)
  refine (hasSum_nat_add_iff' 1).mp ?_
  have h1 : ((∫ y in ε..1, gq 1 y) + ∫ y in ε..1, ∑' n, f1S n y)
      - ∑ i ∈ range 1, ∫ y in ε..1, gq (i + 1) y = ∫ y in ε..1, ∑' n, f1S n y := by simp
  rw [h1]
  convert termwise_on_eps hε hε1 using 1
  funext n; exact e n

end QOU.Observations.BetheLogSeries
