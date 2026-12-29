import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.GrowthGLt

/-!
# The growth function on the imaginary axis: `growthG_second`

A step of `GrowthFunction`.

Archimedean step: T3 growthG_second
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

variable (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3)

include hu hu1

theorem growthG_second : Tendsto (fun y => (growthG u y - growthG u (2 * Real.pi - saddleAngle u)) /
    (y - (2 * Real.pi - saddleAngle u)) ^ 2) (𝓝[≠] (2 * Real.pi - saddleAngle u))
    (𝓝 (-(2 * Real.sin (saddleAngle u) / 2))) := by
  set y₀ := 2 * Real.pi - saddleAngle u with hy0
  have hc : 2 * Real.cosh u - 2 * Real.cos y₀ = 1 := by
    rw [hy0, Real.cos_two_pi_sub, cos_saddleAngle hu hu1]; ring
  have hL : HasDerivAt (fun y => Real.log (2 * Real.cosh u - 2 * Real.cos y))
      (-(2 * Real.sin (saddleAngle u))) y₀ := by
    have h1 := ((Real.hasDerivAt_cos y₀).const_mul 2).const_sub (2 * Real.cosh u)
    have h2 := h1.log (by rw [hc]; norm_num)
    convert h2 using 1
    rw [hc, hy0, Real.sin_two_pi_sub]; ring
  have hs := hasDerivAt_iff_tendsto_slope.1 hL
  refine HasDerivAt.lhopital_zero_nhdsNE
    (f' := fun y => Real.log (2 * Real.cosh u - 2 * Real.cos y)) (g' := fun y => 2 *
        (y - y₀)) ?_ ?_ ?_ ?_ ?_ ?_
  · exact Eventually.of_forall fun y => (hasDerivAt_growthG hu y).sub_const _
  · refine Eventually.of_forall fun y => ?_
    refine HasDerivAt.congr_deriv (f := fun y => (y - y₀) ^ 2) (((hasDerivAt_id y).sub_const y₀).pow 2) ?_
    simp
  · filter_upwards [self_mem_nhdsWithin] with y hy
    exact mul_ne_zero two_ne_zero (sub_ne_zero.2 hy)
  · have : ContinuousAt (fun y => growthG u y - growthG u y₀) y₀ :=
      ((hasDerivAt_growthG hu y₀).sub_const _).continuousAt
    simpa using this.tendsto.mono_left nhdsWithin_le_nhds
  · have : ContinuousAt (fun y : ℝ => (y - y₀) ^ 2) y₀ := by fun_prop
    simpa using this.tendsto.mono_left nhdsWithin_le_nhds
  · have := hs.div_const 2
    rw [neg_div] at this
    refine this.congr fun y => ?_
    rw [slope_def_field, hc, Real.log_one, sub_zero, div_div, mul_comm (y - y₀)]

end MathlibExt.FigureEightGrowth
