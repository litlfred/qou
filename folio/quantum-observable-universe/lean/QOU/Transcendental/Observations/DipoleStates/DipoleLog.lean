import QOU.Transcendental.Observations.DipoleStates.ExcitationLog

/-!
# DipoleStates: `dipole_log`

One archimedean statement of `QOU.Transcendental.Observations.DipoleStates`.

Archimedean step: T3 dipole_log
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

/-- `∫ x ln(x/p²)` over the excitation energies, evaluated. -/
theorem dipole_log {hp : 0 < p} (h : IsDipoleMeasure hp μ) :
    p * ∫ E, (E + p ^ 2) * Real.log ((E + p ^ 2) / p ^ 2) ∂μ
      = 2 + 4 * Real.log 2
        + ∑' n : ℕ, (2 / ((n : ℝ) + 1) - ∫ y in (0:ℝ)..1, gq (n + 1) y) := by
  haveI := h.finite
  haveI : IsFiniteMeasure (excitation p μ) := by infer_instance
  rw [← excitation_integral (fun x => x * Real.log (x / p ^ 2))]
  refine bethe_log_sum_over_states hp _ (excitation_pos h) (excitation_first h) (excitation_log h)
    ?_ ?_ (excitation_resolvent h)
  · rw [excitation_integral (fun _ => 1), ← dipole_mass h]; simp
  · rw [excitation_integral (fun x => x), dipole_energy h]

end QOU.Transcendental.Observations.DipoleStates
