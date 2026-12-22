/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# A bound `C e^{-c Im w}` forces the limit `0` upwards

Archimedean step: T3 `tendsto_zero_of_decay`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {w : ℂ}

/-- A bound `C e^{-c Im w}` forces the limit `0` upwards. -/
theorem tendsto_zero_of_decay {f : ℂ → ℂ} {C : ℝ} (hc : 0 < c) {w : ℂ}
    (h : ∀ y : ℝ, ‖f (w + y * I)‖ ≤ C * Real.exp (-((w + y * I).im * c))) :
    Tendsto (fun y : ℝ => f (w + y * I)) atTop (𝓝 0) := by
  have h2 : Tendsto (fun y : ℝ => C * Real.exp (-((w + y * I).im * c))) atTop (𝓝 0) := by
    have : Tendsto (fun y : ℝ => (w.im + y) * c) atTop atTop :=
      (tendsto_atTop_add_const_left _ _ tendsto_id).atTop_mul_const hc
    simpa using (Real.tendsto_exp_neg_atTop_nhds_zero.comp this).const_mul C
  exact squeeze_zero_norm h h2

end Complex.Faddeev
