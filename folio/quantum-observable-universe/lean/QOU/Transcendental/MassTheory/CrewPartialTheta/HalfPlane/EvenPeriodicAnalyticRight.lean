import QOU.Transcendental.MassTheory.CrewPartialTheta.HalfPlane.EvenPeriodicRadialLimitZero

/-!
# Resurgence of partial theta series: the right half-plane: `EvenPeriodic.analytic_right`

A step of `HalfPlane`.

Archimedean step: T2 EvenPeriodic.analytic_right
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The partial theta series is analytic on the right half-plane. -/
theorem EvenPeriodic.analytic_right (h : EvenPeriodic N g) {b : ℕ} (hb : 0 < b) :
    AnalyticOnNhd ℂ (fun x => partialTheta g (toUpper b x)) {x | 0 < x.re} := by
  refine DifferentiableOn.analyticOnNhd (fun x hx => ?_) (isOpen_lt continuous_const continuous_re)
  have hx0 : x ≠ 0 := fun h => by
    have : 0 < x.re := hx
    simp [h] at this
  have h1 : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have h3 : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have h2 : DifferentiableAt ℂ (toUpper b) x := by
    unfold toUpper
    exact (differentiableAt_const _).div (by fun_prop) (by simp [h1, hx0, h3])
  have h4 := (hasDerivAt_qser h.qCoeff (-1 / 2) (toUpper_im_pos hb hx)).differentiableAt
  exact (DifferentiableAt.comp (g := partialTheta g) x h4 h2).differentiableWithinAt

end MathlibExt.PartialTheta
