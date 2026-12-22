/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# `|q̃| < 1`

Archimedean step: T3 `norm_dualNome_lt_one`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b : ℂ}

/-- `|q̃| < 1`. -/
theorem norm_dualNome_lt_one (hb : 0 < b.re) (hi : 0 < b.im) : ‖dualNome b‖ < 1 := by
  obtain ⟨-, h1, h2⟩ := inv_re_pos_im_neg hb hi
  unfold dualNome; rw [norm_exp, Real.exp_lt_one_iff]
  have : (-(2 * Real.pi * I * (b⁻¹ * b⁻¹))).re = 4 * Real.pi * (b⁻¹.re * b⁻¹.im) := by simp; ring
  rw [this]; have := Real.pi_pos; have := mul_neg_of_pos_of_neg h1 h2; nlinarith

end Complex.Faddeev
