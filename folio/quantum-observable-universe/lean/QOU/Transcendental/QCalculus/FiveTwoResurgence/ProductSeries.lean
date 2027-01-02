import QOU.Transcendental.QCalculus.FiveTwoResurgence.SeriesNearZero
import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsMul

/-!
# Products of convergent integer power series

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 product_series
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology

open ConvergentSeries in
/-- **A product of convergent integer power series converges near `0`**, to the product of the values. -/
theorem product_series {A E : PowerSeries ℤ} {κ₀ : ℂ} (h0 : κ₀ ≠ 0)
    (sA : Summable fun n => ((PowerSeries.coeff n A : ℤ) : ℂ) * κ₀ ^ n)
    (sE : Summable fun n => ((PowerSeries.coeff n E : ℤ) : ℂ) * κ₀ ^ n) :
    ∀ κ : ℂ, ‖κ‖ ≤ ‖κ₀‖ / 2 → ∀ a x, HasSum (fun n => ((PowerSeries.coeff n A : ℤ) : ℂ) * κ ^ n) a →
      HasSum (fun n => ((PowerSeries.coeff n E : ℤ) : ℂ) * κ ^ n) x →
      HasSum (fun n => ((PowerSeries.coeff n (A * E) : ℤ) : ℂ) * κ ^ n) (a * x) := by
  intro κ hκ a x ha hx
  obtain ⟨T, hT⟩ : ∃ T : PowerSeries ℤ →+* PowerSeries ℂ, T = PowerSeries.map (Int.castRingHom ℂ) := ⟨_, rfl⟩
  have co : ∀ n p, PowerSeries.coeff n (T p) = ((PowerSeries.coeff n p : ℤ) : ℂ) := fun n p => by
    rw [hT, PowerSeries.coeff_map, eq_intCast]
  obtain ⟨-, -, nA, -⟩ := series_near_zero h0 sA
  obtain ⟨-, -, nE, -⟩ := series_near_zero h0 sE
  simp only [← co] at nA nE ha hx ⊢
  have E1 : Evals (‖κ₀‖ / 2) κ (T A) _ _ := ⟨⟨_, le_rfl, nA.hasSum⟩, ha⟩
  have E2 : Evals (‖κ₀‖ / 2) κ (T E) _ _ := ⟨⟨_, le_rfl, nE.hasSum⟩, hx⟩
  rw [map_mul]
  exact (evals_mul (by positivity) hκ E1 E2).2

end QOU.QCalculus.FiveTwoResurgence
