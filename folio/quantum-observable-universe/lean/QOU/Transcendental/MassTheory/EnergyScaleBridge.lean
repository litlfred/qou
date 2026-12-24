import QOU.Transcendental.MassTheory.EnergyScaleBridge.BetaPos

/-
# The Euler derivative as the bridge between the two CAL-1 charts (analytic half)

Algebraic half: `QOU.Observations.EnergyScaleBridge`. Audit:
`docs/audits/2026-11-27-energy-scale-bridge.md`.

This file supplies the calculus that the algebraic half takes as data.

* `euler_reading_of_log`: for `f > 0` differentiable at `q`, `q · d/dq log f = q f'/f`.
  The mass-chart reading is the Euler derivative of the log-chart reading.
* `ratio_flow_eq`: `q · d/dq (L_X/L_e) = ratioFlow (L_X) (Units.mk0 L_e _) (q L_X') (q L_e')`.
* `chart_gap_real`: so `E₁ − E₀ = m · (L_e/w_e) · q·d/dq (L_X/L_e)`.
* `electron_log_neg`: `log τ_e < 0` on `1 ≤ q ≤ 6/5`, the hypothesis `L_e < 0` of the
  sign results.
* `beta_pos`: `log q > 0` for `q > 1`.

No measured value enters.

The earlier steps of this file are a chain of modules under `EnergyScaleBridge/`, one
archimedean step each (issue #12834).

Archimedean step: T3 np_cell_charts_disagree
-/

namespace QOU.Transcendental.MassTheory.EnergyScaleBridge

open QOU.Observations.EnergyScaleBridge QOU.Observations.ElectronWeightAdditivity

/-- **n−p, both charts, at the electron.** On `1 < q ≤ 6/5`, for any `w_e > 0`, the log chart
puts the neutron (`τ_n = q⁻²τ_p`) above the proton and the mass chart puts it below. -/
theorem np_cell_charts_disagree (m q we : ℝ) (hm : 0 < m) (h1 : 1 < q) (h2 : q ≤ 6 / 5)
    (hwe : 0 < we) :
    0 < m * (-2 * Real.log q) / Real.log (tauE q) ∧ m * (-2) / we < 0 := by
  have hLe : Real.log (tauE q) < 0 := electron_log_neg q h1.le h2
  have hlog := np_cell_log_pos m (Real.log q) (Units.mk0 (Real.log (tauE q)) hLe.ne)
    hm (beta_pos q h1) hLe
  have hmass := np_cell_mass_neg m (Units.mk0 we hwe.ne') hm hwe
  simpa [div_eq_mul_inv] using And.intro hlog hmass

end QOU.Transcendental.MassTheory.EnergyScaleBridge
