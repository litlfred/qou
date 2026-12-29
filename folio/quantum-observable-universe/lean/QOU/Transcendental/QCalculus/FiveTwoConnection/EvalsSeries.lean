import QOU.Transcendental.QCalculus.FiveTwoConnection.EvalsWeight
import QOU.Transcendental.QCalculus.FiveTwoConnection.SummableGauss
import QOU.Transcendental.QCalculus.FigureEightResurgence.EvalsInvPoch

/-!
# The values of the series

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: T3 evals_series
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

open ConvergentSeries Complex.Faddeev
open QCalculus.FiveTwoStokesQSeries (weight map_invQPoch)
open QCalculus.FigureEightStokesQSeries (invQPoch)
open QOU.QCalculus.GaroufalidisWheelerFigureEight (qPochFin)

/-- **The values of the series** `∑ σⁿ q^{ex n} (q;q)_n⁻³ · weight` with `ex n ≥ n(n-1)/2`. -/
theorem evals_series {ρ : ℝ} {κ : ℂ} (hρ : 0 ≤ ρ) (h1 : ρ < 1) (hκ : ‖κ‖ ≤ ρ) {σ : ℂ} (hσ : ‖σ‖ = 1) {k s : ℕ}
    (hk : k < 3) {ex ν : ℕ → ℕ} (hex : ∀ n, n * (n - 1) / 2 ≤ ex n) (hν : ∀ n, ν n ≤ 2 * n + s)
    (adm : QDifferenceDuality.Admissible fun n =>
      PowerSeries.C (σ ^ n) * PowerSeries.X ^ ex n * invQPoch ℂ n ^ 3 * weight ℂ k n (ν n)) :
    ∃ M : ℝ, Evals ρ κ (QDifferenceDuality.qSum fun n =>
      PowerSeries.C (σ ^ n) * PowerSeries.X ^ ex n * invQPoch ℂ n ^ 3 * weight ℂ k n (ν n)) M
        (∑' n, σ ^ n * κ ^ ex n * (qPochFin κ κ n)⁻¹ ^ 3 * weightVal κ k n (ν n)) := by
  obtain ⟨W, W0, hW⟩ := evals_weight hρ h1 hκ s
  have g0 : 0 ≤ (1 - ρ)⁻¹ := inv_nonneg.2 (by linarith)
  have P : ∀ n, Evals ρ κ (invQPoch ℂ n) ((1 - ρ)⁻¹ ^ n) (qPochFin κ κ n)⁻¹ := fun n => by
    have := FigureEightResurgence.evals_inv_poch hρ h1 hκ n
    rwa [FigureEightResurgence.toC, map_invQPoch] at this
  refine ⟨_, evals_qSum hρ hκ adm (fun n => evals_mul hρ hκ (evals_mul hρ hκ (evals_monomial ρ κ (σ ^ n) (ex n)) (?_ :
    Evals ρ κ (invQPoch ℂ n ^ 3) (((1 - ρ)⁻¹ ^ 3) ^ n) ((qPochFin κ κ n)⁻¹ ^ 3))) (hW k n (ν n) hk (hν n))) ?_⟩
  · convert evals_mul hρ hκ (evals_mul hρ hκ (P n) (P n)) (P n) using 1 <;> ring
  · refine ((summable_gauss hρ h1 (pow_nonneg g0 3)).mul_left W).of_nonneg_of_le (fun n => by positivity) fun n => ?_
    rw [norm_pow, hσ, one_pow, one_mul]
    have := pow_le_pow_of_le_one hρ h1.le (hex n)
    calc _ ≤ ρ ^ (n * (n - 1) / 2) * ((1 - ρ)⁻¹ ^ 3) ^ n * (W * ((n : ℝ) + 1) ^ 2) := by gcongr
      _ = _ := by ring

end QOU.QCalculus.FiveTwoConnection
