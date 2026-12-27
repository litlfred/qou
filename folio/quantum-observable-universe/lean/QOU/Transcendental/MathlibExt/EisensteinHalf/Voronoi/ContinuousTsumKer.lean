import QOU.Transcendental.MathlibExt.EisensteinHalf.Voronoi.HasSumKer

/-!
# Voronoi's formula at spectral parameter ½: `continuous_tsum_ker`

A step of `Voronoi`.

Archimedean step: T2 continuous_tsum_ker
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

section
variable {c : ℂ} (hc : 0 < c.re)
include hc

theorem continuous_tsum_ker : Continuous fun x : ℝ => ∑' m : ℕ, ker (c * (m + 1)) x := by
  refine continuous_iff_continuousAt.2 fun x₀ => ?_
  refine ContinuousOn.continuousAt (s := Metric.ball x₀ 1) ?_ (Metric.ball_mem_nhds _ one_pos)
  refine continuousOn_tsum (fun m => (continuous_ker (by
    simpa using mul_pos hc m.cast_add_one_pos)).continuousOn)
    (summable_sq.mul_left (2 * (|x₀| + 1) / c.re ^ 2)) fun m x hx => ?_
  refine (norm_ker_le hc m x).trans ?_
  have : |x| ≤ |x₀| + 1 := by
    have h1 := abs_sub_abs_le_abs_sub x x₀
    have h2 : |x - x₀| < 1 := by simpa [Real.dist_eq] using hx
    linarith
  gcongr

end

end MathlibExt.EisensteinHalf
