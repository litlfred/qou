import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.Defs

/-!
# Local integrability of the kernels in hyperbolic space: `isCompact_ch_le`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable`.

Archimedean step: T3 `isCompact_ch_le`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- **The balls are relatively compact.** -/
lemma isCompact_ch_le (C : ℝ) : IsCompact {x : H3 | ch x ≤ C} := by
  rw [isOpenEmbedding_coords.isInducing.isCompact_iff]
  have e : coords '' {x : H3 | ch x ≤ C} = {p : ℂ × ℝ | ‖p.1‖ ^ 2 + p.2 ^ 2 + 1 ≤ 2 * C * p.2 ∧ 0 ≤ p.2} := by
    ext p
    constructor
    · rintro ⟨x, hx, rfl⟩
      have h := x.pos
      refine ⟨?_, h.le⟩
      change ‖x.z‖ ^ 2 + x.t ^ 2 + 1 ≤ 2 * C * x.t
      have hx' : (x.z.re ^ 2 + x.z.im ^ 2 + x.t ^ 2 + 1) * x.t⁻¹ / 2 ≤ C := (ch_eq x).symm.trans_le hx
      rw [div_le_iff₀ two_pos, ← div_eq_mul_inv, div_le_iff₀ h] at hx'
      rw [Complex.sq_norm, Complex.normSq_apply]; linarith
    · rintro ⟨h1, h2⟩
      have hp : 0 < p.2 := lt_of_le_of_ne h2 fun h => by
        rw [← h] at h1; nlinarith [sq_nonneg ‖p.1‖]
      refine ⟨⟨p.1, p.2, hp⟩, ?_, rfl⟩
      refine (ch_eq _).trans_le ?_
      change (p.1.re ^ 2 + p.1.im ^ 2 + p.2 ^ 2 + 1) * p.2⁻¹ / 2 ≤ C
      rw [Complex.sq_norm, Complex.normSq_apply] at h1
      rw [div_le_iff₀ two_pos, ← div_eq_mul_inv, div_le_iff₀ hp]; linarith
  rw [e]
  refine Metric.isCompact_of_isClosed_isBounded ?_ ?_
  · have c1 : IsClosed {p : ℂ × ℝ | ‖p.1‖ ^ 2 + p.2 ^ 2 + 1 ≤ 2 * C * p.2} := isClosed_le (by fun_prop) (by fun_prop)
    have c2 : IsClosed {p : ℂ × ℝ | 0 ≤ p.2} := isClosed_le (by fun_prop) (by fun_prop)
    exact c1.inter c2
  · refine (Metric.isBounded_closedBall (x := (0 : ℂ × ℝ)) (r := 2 * |C|)).subset fun p ⟨h1, h2⟩ => ?_
    have hC : C ≤ |C| := le_abs_self C
    have hC0 := abs_nonneg C
    have h3 : p.2 ≤ 2 * |C| := by
      by_contra h
      push_neg at h
      nlinarith [sq_nonneg ‖p.1‖, mul_le_mul_of_nonneg_right hC h2]
    have h4 : ‖p.1‖ ≤ 2 * |C| := by
      refine abs_le_of_sq_le_sq' ?_ (by positivity) |>.2
      nlinarith [mul_le_mul_of_nonneg_right hC h2, sq_nonneg (p.2 - |C|)]
    rw [mem_closedBall_zero_iff, Prod.norm_def, Real.norm_of_nonneg h2]
    exact max_le h4 h3

end QOU.FluidDynamics.H3
