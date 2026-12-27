import QOU.Transcendental.FluidDynamics.q_ns_alpha_dissipation_bound
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.FluidDynamics.DECNavierStokes

/-!
# `q_ns_alpha_dissipation_bound`, step 2 of 4: `sup_ge_energy_loss_nuQ`

Split from `QOU.Transcendental.FluidDynamics.q_ns_alpha_dissipation_bound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sup_ge_energy_loss_nuQ
-/


namespace QOU.FluidDynamics.QNsAlphaDissipationBound

open MeasureTheory intervalIntegral


/-- At the q-NS viscosity `ν_q = (1 − q⁻¹)/2`: an energy loss of at least `δ ≥ 0`
on `[0, T]` forces `sup_{[0,T]} Ω ≥ δ / ((q − 1) T)`. -/
theorem sup_ge_energy_loss_nuQ {Ω : ℝ → ℝ} {q T E₀ E_T M δ : ℝ} (hq : 1 < q) (hT : 0 < T)
    (hint : IntervalIntegrable Ω volume 0 T)
    (hbal : E_T + 2 * QOU.FluidDynamics.DEC.nuQ q⁻¹ 2⁻¹ *
      (∫ t in (0 : ℝ)..T, Ω t) = E₀)
    (hM : ∀ t ∈ Set.Icc (0 : ℝ) T, Ω t ≤ M) (hδ : 0 ≤ δ) (hloss : δ ≤ E₀ - E_T) :
    δ / ((q - 1) * T) ≤ M := by
  have hq0 : (0 : ℝ) < q := by linarith
  have hq1 : (0 : ℝ) < q - 1 := by linarith
  have hν : 0 < QOU.FluidDynamics.DEC.nuQ q⁻¹ 2⁻¹ := by
    have := two_nuQ q hq0.ne'
    have h2 : 0 < (q - 1) / q := div_pos hq1 hq0
    linarith
  have key := sup_ge_energy_loss hT hν hint hbal hM
  rw [two_nuQ q hq0.ne'] at key
  have hden : (q - 1) / q * T = (q - 1) * T / q := by ring
  rw [hden, div_div_eq_mul_div] at key
  -- key : (E₀ - E_T) * q / ((q - 1) * T) ≤ M
  have hpos : 0 < (q - 1) * T := by positivity
  calc δ / ((q - 1) * T) ≤ (E₀ - E_T) * q / ((q - 1) * T) := by
        apply div_le_div_of_nonneg_right _ hpos.le
        nlinarith
    _ ≤ M := key


end QOU.FluidDynamics.QNsAlphaDissipationBound
