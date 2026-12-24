import QOU.Transcendental.Observations.DipoleStates.DipoleStates

/-!
# DipoleStates: `sum_rule`

One archimedean statement of `QOU.Transcendental.Observations.DipoleStates`.

Archimedean step: T3 sum_rule
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.DipoleStates

open MeasureTheory Set Polynomial InnerProductSpace Filter Topology
open QOU.Observations.CoulombDipoleResolvent QOU.Observations.BetheLogSeries
open QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels
open QOU.Transcendental.Observations.CoulombGap
open QOU.Transcendental.Observations.CoulombSpectrum
open QOU.Transcendental.Observations.DipoleWeakResolvent
open QOU.Transcendental.Observations.LogMomentIntegrable
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {p : ℝ}

variable {μ : Measure ℝ}

/-- **The sum rule** `∑ₙ x_n w_n + ∫ x dμ = 1/p`, over the P levels and the continuum. -/
theorem sum_rule {hp : 0 < p} (h : IsDipoleMeasure hp μ) :
    ∑' n, weightP hp n * gapP p n + ∫ E in Ici 0, (E + p ^ 2) ∂μ = 1 / p := by
  have hi := (excitation_integrable (p := p) (fun x => x)).1 (excitation_first h)
  rw [(dipole_states h (g := fun x => x) hi).tsum_eq, dipole_energy h, sub_add_cancel]

end QOU.Transcendental.Observations.DipoleStates
