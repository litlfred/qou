import QOU.Transcendental.MathlibExt.QGammaClassicalLimit.TendstoStageOne

/-!
# `QGammaClassicalLimit`, step 16 of 18: `tendsto_stageOne_bounds`

One archimedean step per module; the overview is in `QGammaClassicalLimit.lean`.

Archimedean step: T1 tendsto_stageOne_bounds
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

/-- The upper and lower classical stages both tend to `Γ(x)`. -/
theorem tendsto_stageOne_bounds {x : ℝ} (hx : 0 < x) :
    Tendsto (fun n : ℕ => stageOne x n * ((n + 1) * ((n : ℝ) + 1 + x) ^ (x - 1))) atTop
      (𝓝 (Real.Gamma x)) ∧
    Tendsto (fun n : ℕ => stageOne x n * ((n : ℝ) + 1) ^ x) atTop (𝓝 (Real.Gamma x)) := by
  have r0 := tendsto_ratio 0
  simp only [add_zero] at r0
  constructor
  · have h := (tendsto_stageOne x).mul (r0.mul ((tendsto_ratio x).rpow_const
      (p := x - 1) (Or.inl one_ne_zero)))
    simp only [Real.one_rpow, mul_one] at h
    refine h.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with n hn
    have hn' : (0 : ℝ) < n := by positivity
    rw [Real.div_rpow (by positivity) hn'.le, Real.rpow_sub_one hn'.ne' x]
    have := (Real.rpow_pos_of_pos hn' x).ne'
    field_simp
  · have h := (tendsto_stageOne x).mul (r0.rpow_const (p := x) (Or.inl one_ne_zero))
    simp only [Real.one_rpow, mul_one] at h
    refine h.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with n hn
    have hn' : (0 : ℝ) < n := by positivity
    rw [Real.div_rpow (by positivity) hn'.le]
    have := (Real.rpow_pos_of_pos hn' x).ne'
    field_simp

end MathlibExt.QGammaClassicalLimit
