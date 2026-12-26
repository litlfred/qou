import QOU.Transcendental.Observations.DipoleStates.SumRule

/-!
# The 1s dipole, resolved over all P states

`p` is the scale of the 1s state (`p = b`), `v = r e^{−pr}` is the radial part of its gradient, and `H`
is the radial Coulomb operator of orbital number `1`. The energy of the 1s state is `−p²`, so
`x = E + p²` is the excitation energy.

`dipole_resolution` gives one measure `μ` on the energies `E` with

* `∫ dμ = ‖v‖² = 1/(4p³)` and `∫ (E + p²) dμ = 1/p`: the sum rule, with no state left out;
* `∫ (E + p² + k)⁻¹ dμ = matS p √(p² + k)`: the explicit resolvent;
* the P levels `−p²/(n + 2)²` with weights `|⟨S_n, v⟩|²/‖S_n‖²`, and no other point masses.

`bethe_log_states` is the Bethe logarithm of 1s as the sum over the P levels plus the integral over the
continuum. Nothing about the states is assumed.

Archimedean step: T3 bethe_log_states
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

/-- **The Bethe logarithm of 1s as a sum over all P states.** -/
theorem bethe_log_states {hp : 0 < p} (h : IsDipoleMeasure hp μ) :
    p * (∑' n, weightP hp n * (gapP p n * Real.log (gapP p n / p ^ 2))
        + ∫ E in Ici 0, (E + p ^ 2) * Real.log ((E + p ^ 2) / p ^ 2) ∂μ)
      = 2 + 4 * Real.log 2
        + ∑' n : ℕ, (2 / ((n : ℝ) + 1) - ∫ y in (0:ℝ)..1, gq (n + 1) y) := by
  have hi : Integrable (fun x : ℝ => x * Real.log (x / p ^ 2)) (excitation p μ) := by
    refine ((excitation_log h).sub ((excitation_first h).mul_const (Real.log (p ^ 2)))).congr ?_
    filter_upwards [excitation_pos h] with x hx
    rw [Pi.sub_apply, Real.log_div hx.ne' (by positivity)]; ring
  rw [(dipole_states h (g := fun x => x * Real.log (x / p ^ 2))
    ((excitation_integrable _).1 hi)).tsum_eq, sub_add_cancel, dipole_log h]

end QOU.Transcendental.Observations.DipoleStates
