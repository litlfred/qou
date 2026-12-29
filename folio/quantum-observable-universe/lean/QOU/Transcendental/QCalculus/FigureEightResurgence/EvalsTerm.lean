import QOU.Transcendental.QCalculus.FigureEightResurgence.EvalsEisenstein
import QOU.Transcendental.QCalculus.FigureEightResurgence.EvalsInvPoch
import QOU.Transcendental.QCalculus.FigureEightResurgence.EvalsHarm

/-!
# The value of one term

One step of the chain in `FigureEightResurgence.lean`.



Archimedean step: T3 evals_term
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open ConvergentSeries Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The value of one term of `G`.** -/
theorem evals_term {ρ : ℝ} {κ : ℂ} (hρ : 0 ≤ ρ) (h1 : ρ < 1) (hκ : ‖κ‖ ≤ ρ) (j k : ℕ) : ∃ W : ℝ, ∀ n : ℕ,
    Evals ρ κ (toC (QCalculus.FigureEightStokesQSeries.term ℤ j k n))
      (ρ ^ QCalculus.FigureEightStokesQSeries.expo k n * ((1 - ρ)⁻¹ ^ n) ^ 2 * (W + n * (4 * (1 - ρ)⁻¹)))
      ((-1) ^ n * κ ^ QCalculus.FigureEightStokesQSeries.expo k n * (qPochFin κ κ n)⁻¹ ^ 2 *
        if j = 0 then 1 else 2 * ((k : ℂ) - 1) + E1 κ + 2 * harm κ n) := by
  have i0 : 0 ≤ (1 - ρ)⁻¹ := inv_nonneg.2 (by linarith)
  obtain ⟨M, hM⟩ := evals_eisenstein hρ h1 hκ
  refine ⟨max 1 (‖2 * ((k : ℂ) - 1)‖ + M), fun n => ?_⟩
  have base := evals_mul hρ hκ (evals_monomial ρ κ ((-1) ^ n) (QCalculus.FigureEightStokesQSeries.expo k n))
    (evals_mul hρ hκ (evals_inv_poch hρ h1 hκ n) (evals_inv_poch hρ h1 hκ n))
  have w : Evals ρ κ (toC (if j = 0 then 1 else QCalculus.FigureEightStokesQSeries.weight1 ℤ k n))
      (max 1 (‖2 * ((k : ℂ) - 1)‖ + M) + n * (4 * (1 - ρ)⁻¹))
      (if j = 0 then 1 else 2 * ((k : ℂ) - 1) + E1 κ + 2 * harm κ n) := by
    have np : 0 ≤ (n : ℝ) * (4 * (1 - ρ)⁻¹) := by positivity
    split_ifs with h
    · obtain ⟨⟨S, hS, r1⟩, r2⟩ := evals_monomial ρ κ 1 0
      rw [map_one, one_mul, pow_zero] at r1 r2
      rw [map_one]
      refine ⟨⟨S, hS.trans ?_, r1⟩, by simpa using r2⟩
      simp only [norm_one, one_mul, pow_zero]
      exact (le_max_left _ _).trans (le_add_of_nonneg_right np)
    · obtain ⟨⟨S, hS, r1⟩, r2⟩ := evals_add hρ (evals_add hρ (evals_monomial ρ κ (2 * ((k : ℂ) - 1)) 0) hM)
        (evals_mul hρ hκ (evals_monomial ρ κ 2 0) (evals_harm hρ h1 hκ n))
      have e : toC (QCalculus.FigureEightStokesQSeries.weight1 ℤ k n) =
          PowerSeries.C (2 * ((k : ℂ) - 1)) * PowerSeries.X ^ 0 + toC (QCalculus.FigureEightStokesQSeries.E1 ℤ) +
            PowerSeries.C 2 * PowerSeries.X ^ 0 *
              toC (∑ j ∈ Finset.range n, QCalculus.FigureEightStokesQSeries.ratio ℤ j) := by
        rw [QCalculus.FigureEightStokesQSeries.weight1, map_add, map_add, map_mul]
        have c1 : toC (PowerSeries.C (2 * ((k : ℤ) - 1))) = PowerSeries.C (2 * ((k : ℂ) - 1)) := by
          rw [toC, PowerSeries.map_C]; congr 1; simp
        have c2 : toC 2 = PowerSeries.C 2 := by rw [map_ofNat, map_ofNat]
        rw [← c1, ← c2, pow_zero, mul_one, mul_one]; simp
      rw [e]
      refine ⟨⟨S, hS.trans ?_, r1⟩, by simpa using r2⟩
      have := le_max_right 1 (‖2 * ((k : ℂ) - 1)‖ + M)
      have t : ‖(2 : ℂ)‖ * ρ ^ 0 * (n * (2 * (1 - ρ)⁻¹)) = n * (4 * (1 - ρ)⁻¹) := by
        rw [Complex.norm_ofNat]; ring
      rw [t, pow_zero, mul_one]
      linarith
  have r := evals_mul hρ hκ base w
  convert r using 1
  · rw [QCalculus.FigureEightStokesQSeries.term, map_mul, map_mul, map_mul, map_pow, map_pow, map_pow, map_neg,
      map_one, map_pow, map_neg, map_one, pow_two (toC _)]
    have : toC PowerSeries.X = PowerSeries.X := by rw [toC, PowerSeries.map_X]
    rw [this]
  · rw [norm_pow, norm_neg, norm_one, one_pow]; ring
  · ring


end QOU.QCalculus.FigureEightResurgence
