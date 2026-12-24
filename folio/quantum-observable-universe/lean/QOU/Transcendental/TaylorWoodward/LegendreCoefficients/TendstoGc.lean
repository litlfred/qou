/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LegendreCoefficients.TendstoGcSqrt

set_option autoImplicit false

/-!
# The coefficients of `(1 - x) ^ (-1/2)`: `tendsto_gc`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

theorem tendsto_gc : Tendsto (gc : ℕ → ℝ) atTop (𝓝 0) := by
  have h : Tendsto (fun n : ℕ => √(2 * n + 1)) atTop atTop := by
    refine tendsto_atTop.2 fun b => ?_
    filter_upwards [(tendsto_natCast_atTop_atTop (R := ℝ)).eventually_ge_atTop (b ^ 2)] with n hn
    exact Real.le_sqrt_of_sq_le (by linarith [sq_nonneg b])
  have := tendsto_gc_sqrt.div_atTop h
  refine this.congr fun n => ?_
  have : √(2 * (n : ℝ) + 1) ≠ 0 := (Real.sqrt_pos.2 (by positivity)).ne'
  field_simp

end

end MathlibExt.LegendreSum
