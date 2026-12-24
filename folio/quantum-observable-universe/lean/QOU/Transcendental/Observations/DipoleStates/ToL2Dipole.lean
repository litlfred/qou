import QOU.Transcendental.Observations.DipoleStates.KapFormNe

/-!
# DipoleStates: `toL2_dipole`

One archimedean statement of `QOU.Transcendental.Observations.DipoleStates`.

Archimedean step: T3 toL2_dipole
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

/-- `v = r e^{−pr}` in the form space of orbital number `1`. -/
noncomputable def dipole (hp : 0 < p) : formSpace 1 (p / 2) (kapForm p) :=
  ⟨gradPair 0 (p / 2) (kapForm p) hp 1, gradient_mem hp 1⟩

/-- `v = r e^{−pr}` in `L²`. -/
noncomputable def dipL2 (hp : 0 < p) : L2 := expL2 hp X

theorem toL2_dipole (hp : 0 < p) : toL2 1 (p / 2) (kapForm p) (dipole hp) = dipL2 hp := by
  have h : (kapForm p : ℂ) ≠ 0 := by exact_mod_cast kapForm_ne hp
  rw [toL2_apply]
  show ((kapForm p : ℂ)⁻¹) • (gradPair 0 (p / 2) (kapForm p) hp 1).snd = _
  rw [gradPair_snd, smul_smul, inv_mul_cancel₀ h, one_smul, dipL2]
  simp

end QOU.Transcendental.Observations.DipoleStates
