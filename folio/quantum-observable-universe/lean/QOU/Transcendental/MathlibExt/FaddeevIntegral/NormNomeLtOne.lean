/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# `|q| < 1`

Archimedean step: T3 `norm_nome_lt_one`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b : ℂ}

/-- `|q| < 1`. -/
theorem norm_nome_lt_one (hb : 0 < b.re) (hi : 0 < b.im) : ‖nome b‖ < 1 := by
  unfold nome; rw [norm_exp, Real.exp_lt_one_iff]
  have : (2 * Real.pi * I * (b * b)).re = -(4 * Real.pi * (b.re * b.im)) := by simp; ring
  rw [this]; have := Real.pi_pos; have := mul_pos hb hi; nlinarith

end Complex.Faddeev
