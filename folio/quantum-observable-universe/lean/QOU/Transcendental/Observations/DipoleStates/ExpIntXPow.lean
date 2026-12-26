import QOU.Transcendental.Observations.DipoleStates.ToL2Dipole

/-!
# DipoleStates: `expInt_X_pow`

One archimedean statement of `QOU.Transcendental.Observations.DipoleStates`.

Archimedean step: T3 expInt_X_pow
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

theorem expInt_X_pow {c : ℝ} (hc : 0 < c) (k : ℕ) : expInt hc (X ^ k) = k.factorial / c ^ (k + 1) := by
  rw [expInt, radialReal_X_pow, show (0 : ℝ) + k + 1 = ((k + 1 : ℕ) : ℝ) by push_cast; ring,
    Real.rpow_natCast, Nat.cast_succ, Real.Gamma_nat_eq_factorial, one_div, inv_pow]
  field_simp

end QOU.Transcendental.Observations.DipoleStates
