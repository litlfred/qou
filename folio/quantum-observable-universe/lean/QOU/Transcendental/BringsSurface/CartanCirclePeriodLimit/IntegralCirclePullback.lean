import Mathlib.MeasureTheory.Integral.CircleIntegral

/-!
# The circle integral as an integral over `[0, 1]`

The first step of `QOU.Transcendental.BringsSurface.CartanCirclePeriodLimit`.

Archimedean step: the change of variable `θ = 2πt`.

## References
- [leitner2026] brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

namespace QOU.Transcendental.BringsSurface

/-- The pull-back of `f(z) dz` to `[0, 1]` along the circle, `t ↦ z₀ + r e^{2πit}`. -/
noncomputable def circlePullback (f : ℂ → ℂ) (z₀ : ℂ) (r : ℝ) (t : ℝ) : ℂ :=
  (2 * Real.pi : ℝ) • (deriv (circleMap z₀ r) (2 * Real.pi * t) •
    f (circleMap z₀ r (2 * Real.pi * t)))

lemma integral_circlePullback (f : ℂ → ℂ) (z₀ : ℂ) (r : ℝ) :
    ∫ t in (0 : ℝ)..1, circlePullback f z₀ r t = ∮ z in C(z₀, r), f z := by
  have h := intervalIntegral.smul_integral_comp_mul_left (a := 0) (b := 1)
    (fun θ => deriv (circleMap z₀ r) θ • f (circleMap z₀ r θ)) (2 * Real.pi)
  rw [mul_zero, mul_one] at h
  exact (intervalIntegral.integral_smul _ _).trans h

end QOU.Transcendental.BringsSurface
