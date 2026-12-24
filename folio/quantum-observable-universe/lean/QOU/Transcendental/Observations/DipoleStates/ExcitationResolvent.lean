import QOU.Transcendental.Observations.DipoleStates.ExcitationFirst

/-!
# DipoleStates: `excitation_resolvent`

One archimedean statement of `QOU.Transcendental.Observations.DipoleStates`.

Archimedean step: T3 excitation_resolvent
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

theorem excitation_resolvent {hp : 0 < p} (h : IsDipoleMeasure hp μ) (k : ℝ) (hk : 0 < k) :
    ∫ x, 1 / (x + k) ∂(excitation p μ) = matS p (√(p ^ 2 + k)) := by
  rw [excitation_integral (fun x => 1 / (x + k)), dipole_resolvent h hk]

end QOU.Transcendental.Observations.DipoleStates
