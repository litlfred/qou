import QOU.Transcendental.Observations.CoulombSpectrum
import QOU.Transcendental.Observations.DipoleWeakResolvent
import QOU.Transcendental.Observations.LogMomentIntegrable
import QOU.Transcendental.Observations.CoulombDipoleResolvent.SumOverStates

/-!
# DipoleStates: `kapForm_sq`

One archimedean statement of `QOU.Transcendental.Observations.DipoleStates`.

Archimedean step: T3 kapForm_sq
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

/-- The second parameter of the form of `H + p²`: `(p/2)² + κ₀² = p²`. -/
noncomputable def kapForm (p : ℝ) : ℝ := √(3 * p ^ 2 / 4)

variable {p : ℝ}

theorem kapForm_sq (p : ℝ) : (p / 2) ^ 2 + kapForm p ^ 2 = p ^ 2 := by
  rw [kapForm, Real.sq_sqrt (by positivity)]; ring

end QOU.Transcendental.Observations.DipoleStates
