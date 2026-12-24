import QOU.Transcendental.Observations.DipoleStates.ExpIntXPow

/-!
# DipoleStates: `norm_expL2_sq`

One archimedean statement of `QOU.Transcendental.Observations.DipoleStates`.

Archimedean step: T3 norm_expL2_sq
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

theorem norm_expL2_sq {q : ℝ} (hq : 0 < q) (Q : ℝ[X]) :
    ‖expL2 hq Q‖ ^ 2 = expInt (add_pos hq hq) (Q * Q) := by
  have h := inner_self_eq_norm_sq_to_K (𝕜 := ℂ) (expL2 hq Q)
  rw [inner_expL2] at h
  refine Complex.ofReal_injective ?_
  rw [Complex.ofReal_pow]; exact h.symm

end QOU.Transcendental.Observations.DipoleStates
