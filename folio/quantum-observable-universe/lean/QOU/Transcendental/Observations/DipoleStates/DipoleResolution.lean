import QOU.Transcendental.Observations.DipoleStates.ResolventEq

/-!
# DipoleStates: `dipole_resolution`

One archimedean statement of `QOU.Transcendental.Observations.DipoleStates`.

Archimedean step: T3 dipole_resolution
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

/-- The energy distribution of the 1s dipole. -/
abbrev IsDipoleMeasure (hp : 0 < p) (μ : Measure ℝ) : Prop :=
  IsResolution (toL2 1 (p / 2) (kapForm p)) ((p / 2) ^ 2 + kapForm p ^ 2) (dipole hp) μ

/-- **It exists.** -/
theorem dipole_resolution (hp : 0 < p) : ∃ μ : Measure ℝ, IsDipoleMeasure hp μ :=
  exists_resolution (fun _ h => toL2_injective (kapForm_ne hp) h) _ _

end QOU.Transcendental.Observations.DipoleStates
