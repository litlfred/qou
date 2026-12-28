import QOU.Transcendental.MathlibExt.IdealLimit.TetraIntegralScaleTwo

/-!
# The volume integral when the vertices go to the boundary, step 19 of 21: `tendsto_cornerScale`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.tendsto_cornerScale`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The approach to the corners. -/
noncomputable def cornerScale (n : ℕ) : ℝ := (1 / ((n : ℝ) + 1))

/-- The scale goes to zero. -/
theorem tendsto_cornerScale : Tendsto (fun n => cornerScale n ^ 2) atTop (𝓝 0) := by
  have h : Tendsto cornerScale atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  simpa using h.pow 2

end MathlibExt.GeneralLinear
