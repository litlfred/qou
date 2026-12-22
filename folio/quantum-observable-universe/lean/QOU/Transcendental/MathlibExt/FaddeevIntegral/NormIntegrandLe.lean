/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# The integrand decays like `e^{-ε|x|}` when `ε ≤ Re w ≤ r - ε`

Archimedean step: T3 `norm_integrand_le`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {w : ℂ}

/-- The integrand decays like `e^{-ε|x|}` when `ε ≤ Re w ≤ r - ε`. -/
theorem norm_integrand_le {c κ ε r : ℝ} {w h : ℂ} {x : ℝ} (h1 : ‖h‖ ≤ κ) (h2 : ‖h‖ ≤ κ * Real.exp (-(r * x)))
    (e1 : ε ≤ w.re) (e2 : w.re + ε ≤ r) (hκ : 0 < κ) :
    ‖exp (w * contour c x) * h‖ ≤ κ * Real.exp (-(w.im * c)) * Real.exp (-(ε * |x|)) := by
  rw [norm_mul, norm_exp, re_mul_contour]
  rcases le_total 0 x with hx | hx
  · calc _ ≤ Real.exp (w.re * x - w.im * c) * (κ * Real.exp (-(r * x))) := by gcongr
      _ = κ * Real.exp (w.re * x - w.im * c + -(r * x)) := by rw [Real.exp_add]; ring
      _ ≤ κ * Real.exp (-(w.im * c) + -(ε * |x|)) := by
          refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_) hκ.le; rw [abs_of_nonneg hx]; nlinarith
      _ = _ := by rw [Real.exp_add]; ring
  · calc _ ≤ Real.exp (w.re * x - w.im * c) * κ := by gcongr
      _ ≤ Real.exp (-(w.im * c) + -(ε * |x|)) * κ := by
          refine mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 ?_) hκ.le; rw [abs_of_nonpos hx]; nlinarith
      _ = _ := by rw [Real.exp_add]; ring

end Complex.Faddeev
