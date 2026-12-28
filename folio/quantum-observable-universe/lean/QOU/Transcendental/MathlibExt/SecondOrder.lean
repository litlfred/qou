import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Complex.Basic

/-!
# The quadratic term at a critical point

Archimedean step: T3 tendsto_second_order
-/

set_option autoImplicit false

namespace QOU.MathlibExt

open Filter Topology Metric

/-- If `f' z₀ = 0` and `f'` has derivative `c` at `z₀`, then `(f (z₀ + h) - f z₀)/h² → c/2`. -/
theorem tendsto_second_order {f f' : ℂ → ℂ} {z₀ c : ℂ} (hf : ∀ᶠ z in 𝓝 z₀, HasDerivAt f (f' z) z) (h0 : f' z₀ = 0) (hc : HasDerivAt f' c z₀) :
    Tendsto (fun h : ℂ => (f (z₀ + h) - f z₀) / h ^ 2) (𝓝[≠] 0) (𝓝 (c / 2)) := by
  rw [tendsto_iff_norm_sub_tendsto_zero, Metric.tendsto_nhds]
  intro ε hε
  have h1 := (hasDerivAt_iff_isLittleO.1 hc).def (half_pos hε)
  obtain ⟨δ, hδ, hb⟩ := eventually_nhds_iff_ball.1 (hf.and h1)
  filter_upwards [mem_nhdsWithin_of_mem_nhds (ball_mem_nhds (0 : ℂ) hδ), self_mem_nhdsWithin] with h hh hh0
  have hh0 : h ≠ 0 := hh0
  rw [mem_ball_zero_iff] at hh
  have hn : 0 < ‖h‖ := norm_pos_iff.2 hh0
  have key := (convex_closedBall z₀ ‖h‖).norm_image_sub_le_of_norm_hasDerivWithin_le (𝕜 := ℂ) (f := fun z => f z - c / 2 * (z - z₀) ^ 2)
    (f' := fun z => f' z - c * (z - z₀)) (C := ε / 2 * ‖h‖) (x := z₀) (y := z₀ + h) (fun z hz => ?_) (fun z hz => ?_)
    (mem_closedBall_self hn.le) (by simp)
  · have e : (f (z₀ + h) - f z₀) / h ^ 2 - c / 2 = (f (z₀ + h) - c / 2 * (z₀ + h - z₀) ^ 2 - (f z₀ - c / 2 * (z₀ - z₀) ^ 2)) / h ^ 2 := by
      field_simp; ring
    simp only [add_sub_cancel_left] at key
    rw [Real.dist_eq, sub_zero, abs_norm, e, norm_div, norm_pow, div_lt_iff₀ (by positivity)]
    rw [add_sub_cancel_left]
    refine key.trans_lt ?_
    nlinarith [mul_pos hn hn]
  · have hz' : z ∈ ball z₀ δ := closedBall_subset_ball hh hz
    have d := (hb z hz').1.sub ((((hasDerivAt_id z).sub_const z₀).pow 2).const_mul (c / 2))
    refine (d.congr_deriv ?_).hasDerivWithinAt
    simp; ring
  · have hz' : z ∈ ball z₀ δ := closedBall_subset_ball hh hz
    have := (hb z hz').2
    rw [h0, sub_zero, smul_eq_mul, mul_comm] at this
    refine this.trans ?_
    rw [mem_closedBall, dist_eq_norm] at hz
    gcongr

end QOU.MathlibExt
