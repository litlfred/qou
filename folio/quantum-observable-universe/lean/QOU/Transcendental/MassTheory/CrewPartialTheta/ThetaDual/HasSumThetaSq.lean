import QOU.Transcendental.MassTheory.CrewPartialTheta.ThetaDual.EvenPeriodicQCoeffFour

/-!
# Resurgence of partial theta series: decay of the theta series on rays: `hasSum_theta_sq`

A step of `ThetaDual`.

Archimedean step: T2 hasSum_theta_sq
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The theta series `Σ g(n) e^{2πi n² t}` over `n ≥ 1`. -/
noncomputable def theta (g : ℤ → ℂ) (t : ℂ) : ℂ := qser (sq g) 0 t

theorem hasSum_theta_sq (hq : QCoeff (sq g)) {t : ℂ} (ht : 0 < t.im) :
    HasSum (fun n : ℕ => sq g n * exp (2 * π * I * n * t)) (theta g t) := by
  refine (hq.summable_qser 0 ht).hasSum.congr_fun fun n => ?_
  simp

end MathlibExt.PartialTheta
