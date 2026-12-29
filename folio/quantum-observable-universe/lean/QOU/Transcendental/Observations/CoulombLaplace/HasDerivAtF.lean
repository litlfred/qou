import QOU.Transcendental.Observations.CoulombLaplace.BoundIntegrable

/-!
# CoulombLaplace: `hasDerivAt_F`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLaplace`.

Archimedean step: T3 hasDerivAt_F
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLaplace

open MeasureTheory Set Filter Topology Polynomial InnerProductSpace
open QOU.Transcendental.Observations.CoulombFormDomain

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {u : L2}

theorem hasDerivAt_F (u : L2) (k : ℕ) {z : ℂ} (hz : 0 < z.re) :
    HasDerivAt (lapl u k) (-lapl u (k + 1) z) z := by
  have h := hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (μ := volume.restrict (Ioi (0 : ℝ))) (x₀ := z) (s := Metric.ball z (z.re / 2))
    (F := fun z r => (r : ℂ) ^ k * Complex.exp (-(z * r)) * u r)
    (F' := fun z r => -((r : ℂ) ^ (k + 1) * Complex.exp (-(z * r)) * u r))
    (bound := fun r => expPoly (z.re / 2) (X ^ (k + 1)) r * ‖u r‖)
    (Metric.ball_mem_nhds z (half_pos hz)) (Eventually.of_forall fun w => kernel_measurable k w) ?_
    (kernel_measurable (k + 1) z).neg ?_ (bound_integrable u (k + 1) (half_pos hz)) ?_
  · have h2 := h.2
    rw [integral_neg] at h2
    exact h2
  · refine (bound_integrable u k hz).mono' (kernel_measurable k z) ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with r hr
    rw [norm_mul, norm_kernel k z hr]
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with r hr w hw
    have hr' : (0 : ℝ) < r := hr
    rw [norm_neg, norm_mul, norm_kernel _ w hr]
    refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
    have h1 : z.re / 2 ≤ w.re := by
      have h2 := (Complex.abs_re_le_norm (w - z)).trans_lt (mem_ball_iff_norm.1 hw)
      rw [Complex.sub_re] at h2
      linarith [(abs_lt.1 h2).1]
    simp only [expPoly, eval_pow, eval_X]
    gcongr
  · refine Eventually.of_forall fun r w _ => ?_
    have h1 : HasDerivAt (fun w : ℂ => Complex.exp (-(w * r))) (Complex.exp (-(w * r)) * -(1 * r)) w :=
      ((hasDerivAt_id w).mul_const (r : ℂ)).neg.cexp
    have h2 := (h1.const_mul ((r : ℂ) ^ k)).mul_const (u r)
    refine h2.congr_deriv ?_
    ring

end QOU.Transcendental.Observations.CoulombLaplace
