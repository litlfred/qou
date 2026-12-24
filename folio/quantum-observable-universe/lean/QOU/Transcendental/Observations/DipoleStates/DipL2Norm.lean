import QOU.Transcendental.Observations.DipoleStates.NormExpL2Sq

/-!
# DipoleStates: `dipL2_norm`

One archimedean statement of `QOU.Transcendental.Observations.DipoleStates`.

Archimedean step: T3 dipL2_norm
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

theorem dipL2_norm (hp : 0 < p) : ‖dipL2 hp‖ ^ 2 = 1 / (4 * p ^ 3) := by
  rw [dipL2, norm_expL2_sq, ← pow_two, expInt_X_pow]
  simp [Nat.factorial]; field_simp; ring

end QOU.Transcendental.Observations.DipoleStates
