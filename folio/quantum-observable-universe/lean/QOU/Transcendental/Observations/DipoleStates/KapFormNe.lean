import QOU.Transcendental.Observations.DipoleStates.KapFormSq

/-!
# DipoleStates: `kapForm_ne`

One archimedean statement of `QOU.Transcendental.Observations.DipoleStates`.

Archimedean step: T3 kapForm_ne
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

theorem kapForm_ne (hp : 0 < p) : kapForm p ≠ 0 := (Real.sqrt_pos.2 (by positivity)).ne'

end QOU.Transcendental.Observations.DipoleStates
