import QOU.Transcendental.MathlibExt.KhesinClosed.RingCrossing.IsOpenDet3

/-!
# Gauss's linking integral of a small ellipse around a point of a curve: `dense_det3`

One step towards `gaussInt_ellipse`; see `RingCrossing.lean`.

Archimedean step: T2 dense_det3
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

lemma dense_det3 {v p : E3} (h : ∃ q, det3 p q v ≠ 0) : Dense {N : E3 | det3 N v p ≠ 0} := by
  obtain ⟨q, hq⟩ := h
  refine Metric.dense_iff.2 fun N ε hε => ?_
  by_cases hN : det3 N v p = 0
  · let c := ε / (2 * (‖q‖ + 1))
    have hc : 0 < c := by positivity
    refine ⟨N + c • q, ?_, ?_⟩
    · rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg hc.le]
      have h1 : c * (‖q‖ + 1) = ε / 2 := by
        have : ‖q‖ + 1 ≠ 0 := by positivity
        simp only [c]; field_simp
      linarith [mul_add c ‖q‖ 1]
    · have h1 : det3 (N + c • q) v p = det3 N v p + c * det3 p q v := by
        simp only [det3_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
      change det3 (N + c • q) v p ≠ 0
      rw [h1, hN, zero_add]
      exact mul_ne_zero hc.ne' hq
  · exact ⟨N, Metric.mem_ball_self hε, hN⟩

end MathlibExt.KhesinClosed
