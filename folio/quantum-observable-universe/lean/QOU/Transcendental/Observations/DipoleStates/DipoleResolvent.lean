import QOU.Transcendental.Observations.DipoleStates.DipoleEnergy

/-!
# DipoleStates: `dipole_resolvent`

One archimedean statement of `QOU.Transcendental.Observations.DipoleStates`.

Archimedean step: T3 dipole_resolvent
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

/-- **The resolvent matrix element is the sum over states.** -/
theorem dipole_resolvent {hp : 0 < p} (h : IsDipoleMeasure hp μ) {k : ℝ} (hk : 0 < k) :
    ∫ E, 1 / (E + p ^ 2 + k) ∂μ = matS p (√(p ^ 2 + k)) := by
  have hκ : p < 2 * √(p ^ 2 + k) := by
    have : p ≤ √(p ^ 2 + k) := Real.le_sqrt_of_sq_le (by linarith)
    linarith
  have hc : p ^ 2 + k - ((p / 2) ^ 2 + kapForm p ^ 2) = k := by rw [kapForm_sq]; ring
  have hge : ∀ v : formSpace 1 (p / 2) (kapForm p), 1 * ‖v‖ ^ 2 ≤ ‖v‖ ^ 2
      + (p ^ 2 + k - ((p / 2) ^ 2 + kapForm p ^ 2)) * ‖toL2 1 (p / 2) (kapForm p) v‖ ^ 2 := fun v => by
    rw [hc, one_mul]; have := mul_nonneg hk.le (sq_nonneg ‖toL2 1 (p / 2) (kapForm p) v‖); linarith
  obtain ⟨w, hw⟩ := exists_solution one_pos hge (dipole hp)
  have hr := h.resolvent (p ^ 2 + k) 1 one_pos hge w fun v => by
    rw [← green_inner, ← green_inner, ← hw, inner_add_right, ← Complex.coe_smul, inner_smul_right]
  rw [hc] at hw
  rw [resolvent_eq hp hk hw hκ, toL2_dipole, dipL2, inner_expL2_toLp, Complex.ofReal_re] at hr
  simp only [add_assoc]
  rw [hr, matS]
  refine integral_congr_ae (Eventually.of_forall fun r => ?_)
  simp only [expPoly, dip, eval_X]; ring

end QOU.Transcendental.Observations.DipoleStates
