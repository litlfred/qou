import QOU.Transcendental.MathlibExt.QGammaClassicalLimit.StageBounds

/-!
# `QGammaClassicalLimit`, step 12 of 19: `tendsto_qBracket`

One archimedean step per module; the overview is in `QGammaClassicalLimit.lean`.

Archimedean step: T1 tendsto_qBracket
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

/-- `[x]_q → x` as `q → 1⁻`. -/
theorem tendsto_qBracket (x : ℝ) : Tendsto (fun q => qBracket q x) (𝓝[<] 1) (𝓝 x) := by
  have h := (Real.hasDerivAt_rpow_const (x := 1) (p := x) (Or.inl one_ne_zero))
  rw [hasDerivAt_iff_tendsto_slope] at h
  simp only [Real.one_rpow, mul_one] at h
  refine (h.mono_left (nhdsWithin_mono _ fun a (ha : a < 1) => ha.ne)).congr' ?_
  filter_upwards [self_mem_nhdsWithin] with q hq
  have h1 : q - 1 ≠ 0 := sub_ne_zero.mpr (ne_of_lt hq)
  have h2 : 1 - q ≠ 0 := sub_ne_zero.mpr (ne_of_gt hq)
  rw [slope_def_field, qBracket, Real.one_rpow, div_eq_div_iff h1 h2]; ring

end MathlibExt.QGammaClassicalLimit
