import QOU.Transcendental.FluidDynamics.q_ns_alpha_dissipation_bound.SupGeEnergyLossNuQ
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.FluidDynamics.DECNavierStokes

/-!
# `q_ns_alpha_dissipation_bound`, step 3 of 4: `alpha_ge_one_of_anomaly`

Split from `QOU.Transcendental.FluidDynamics.q_ns_alpha_dissipation_bound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 alpha_ge_one_of_anomaly
-/


namespace QOU.FluidDynamics.QNsAlphaDissipationBound

open MeasureTheory intervalIntegral


/-- **`α ≥ 1` from a dissipation anomaly.** Suppose that for every `q ∈ (1, q₀]`
a trajectory satisfies the energy equality at `ν_q` on a fixed window `[0, T]`,
loses at least `δ > 0` of energy there, and has enstrophy at most `Ωmax q`. Then
`(q − 1) · Ωmax q ≥ δ / T` on `(1, q₀]`. -/
theorem alpha_ge_one_of_anomaly {q₀ T δ : ℝ} (hT : 0 < T) (hδ : 0 < δ)
    (Ω : ℝ → ℝ → ℝ) (E₀ E_T Ωmax : ℝ → ℝ)
    (hint : ∀ q, 1 < q → q ≤ q₀ → IntervalIntegrable (Ω q) volume 0 T)
    (hbal : ∀ q, 1 < q → q ≤ q₀ → E_T q + 2 * QOU.FluidDynamics.DEC.nuQ q⁻¹ 2⁻¹ *
      (∫ t in (0 : ℝ)..T, Ω q t) = E₀ q)
    (hloss : ∀ q, 1 < q → q ≤ q₀ → δ ≤ E₀ q - E_T q)
    (hmax : ∀ q, 1 < q → q ≤ q₀ → ∀ t ∈ Set.Icc (0 : ℝ) T, Ω q t ≤ Ωmax q) :
    ∀ q, 1 < q → q ≤ q₀ → δ / T ≤ (q - 1) * Ωmax q := by
  intro q hq hq₀
  have h := sup_ge_energy_loss_nuQ hq hT (hint q hq hq₀) (hbal q hq hq₀) (hmax q hq hq₀)
    hδ.le (hloss q hq hq₀)
  have hq1 : (0 : ℝ) < q - 1 := by linarith
  rw [div_le_iff₀ (by positivity)] at h
  rw [div_le_iff₀ hT]
  nlinarith


end QOU.FluidDynamics.QNsAlphaDissipationBound
