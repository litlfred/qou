import QOU.Transcendental.Observations.DipoleStates.DipolePos

/-!
# DipoleStates: `excitation_integral`

One archimedean statement of `QOU.Transcendental.Observations.DipoleStates`.

Archimedean step: T3 excitation_integral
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

/-- The distribution of the excitation energy `x = E + p²`. -/
noncomputable abbrev excitation (p : ℝ) (μ : Measure ℝ) : Measure ℝ :=
  μ.map (MeasurableEquiv.addRight (p ^ 2))

theorem excitation_integral (g : ℝ → ℝ) :
    ∫ x, g x ∂(excitation p μ) = ∫ E, g (E + p ^ 2) ∂μ := by
  rw [integral_map_equiv]; rfl

end QOU.Transcendental.Observations.DipoleStates
