import QOU.Transcendental.MathlibExt.QGammaClassicalLimit.TendstoStage

/-!
# `QGammaClassicalLimit`, step 14 of 19: `tendsto_ratio`

One archimedean step per module; the overview is in `QGammaClassicalLimit.lean`.

Archimedean step: T1 tendsto_ratio
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

theorem tendsto_ratio (c : ℝ) :
    Tendsto (fun n : ℕ => ((n : ℝ) + 1 + c) / n) atTop (𝓝 1) := by
  have h := (tendsto_const_div_atTop_nhds_zero_nat (1 + c)).const_add 1
  rw [add_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with n hn
  have : (n : ℝ) ≠ 0 := by positivity
  field_simp; ring

end MathlibExt.QGammaClassicalLimit
