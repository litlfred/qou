import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.ImCLiTwoAnti

/-!
# The growth function on the imaginary axis: `im_cLiTwo_nonneg`

A step of `GrowthFunction`.

Archimedean step: T3 im_cLiTwo_nonneg
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem im_cLiTwo_nonneg {φ : ℝ} (h0 : 0 ≤ φ) (h1 : φ ≤ Real.pi) {a : ℝ} (ha : 0 < a) :
    0 ≤ (cLiTwo (exp (-a + φ * I))).im := by
  have hl : Tendsto (fun b : ℝ => (cLiTwo (exp (-b + φ * I))).im) atTop (𝓝 0) := by
    have h1 : Tendsto (fun b : ℝ => exp (-b + φ * I)) atTop (𝓝 0) := by
      rw [tendsto_zero_iff_norm_tendsto_zero]
      simp only [norm_exp]
      refine (Real.tendsto_exp_neg_atTop_nhds_zero).congr fun b => by simp
    have h2 : ContinuousAt cLiTwo 0 := continuousOn_cLiTwo_closedBall.continuousAt
      (Metric.closedBall_mem_nhds _ one_pos)
    have h3 := (Complex.continuous_im.tendsto _).comp (h2.tendsto.comp h1)
    simpa [Function.comp_def] using h3
  refine le_of_tendsto hl ?_
  filter_upwards [eventually_ge_atTop a] with b hb
  exact im_cLiTwo_anti h0 h1 ha hb

end MathlibExt.FigureEightGrowth
