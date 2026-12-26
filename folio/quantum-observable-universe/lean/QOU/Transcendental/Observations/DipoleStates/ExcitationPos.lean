import QOU.Transcendental.Observations.DipoleStates.ExcitationIntegrable

/-!
# DipoleStates: `excitation_pos`

One archimedean statement of `QOU.Transcendental.Observations.DipoleStates`.

Archimedean step: T3 excitation_pos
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

theorem excitation_pos {hp : 0 < p} (h : IsDipoleMeasure hp μ) :
    ∀ᵐ x ∂(excitation p μ), 0 < x := by
  rw [ae_map_iff (MeasurableEquiv.measurable _).aemeasurable measurableSet_Ioi]
  exact dipole_pos h

end QOU.Transcendental.Observations.DipoleStates
