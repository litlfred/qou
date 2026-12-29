import QOU.Transcendental.MathlibExt.KhesinClosed.RandomSegment.RandomDet

/-!
# A point and a random segment

The segment starts at the distance `E` from a point that moves with the velocity `v`, and its
direction `w` is random in a ball. The mean over `w` of Gauss's density, integrated along the
segment, is at most a constant times `|E × v| / |E|²` (`random_det`). The mean of the inverse of the
distance is at most a constant times `|E|^(-1/2)` (`random_inv`).

Archimedean step: T3 random_inv
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- **The inverse distance of a point and a random segment.** -/
theorem random_inv {r : ℝ} (hr : 1 ≤ r) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ E : E3, E ≠ 0 →
    ∫⁻ t in Icc (0 : ℝ) 1, ∫⁻ w in Metric.closedBall (0 : E3) r, ENNReal.ofReal ‖E - t • w‖⁻¹ ≤
      C * ENNReal.ofReal (√‖E‖)⁻¹ := by
  obtain ⟨C, hC, h⟩ := mean_inv hr
  have hi : IntervalIntegrable (fun t : ℝ => t ^ (-(1 / 2) : ℝ)) volume 0 1 :=
    intervalIntegral.intervalIntegrable_rpow' (by norm_num)
  have hf : ∫⁻ t in Ioc (0 : ℝ) 1, ENNReal.ofReal (t ^ (-(1 / 2) : ℝ)) ≠ ⊤ :=
    ((intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one).1 hi).lintegral_lt_top.ne
  refine ⟨C * ∫⁻ t in Ioc (0 : ℝ) 1, ENNReal.ofReal (t ^ (-(1 / 2) : ℝ)),
    ENNReal.mul_ne_top hC hf, fun E hE => ?_⟩
  have he : 0 < ‖E‖ := norm_pos_iff.2 hE
  have h1 : ∀ t, 0 < t → ∫⁻ w in Metric.closedBall (0 : E3) r, ENNReal.ofReal ‖E - t • w‖⁻¹ ≤
      C * ENNReal.ofReal (√‖E‖)⁻¹ * ENNReal.ofReal (t ^ (-(1 / 2) : ℝ)) := fun t ht => by
    rw [mul_assoc, ← ENNReal.ofReal_mul (by positivity)]
    refine (h E t hE ht).trans (mul_le_mul_right (ENNReal.ofReal_le_ofReal ?_) _)
    rw [Real.rpow_neg ht.le, ← Real.sqrt_eq_rpow, ← mul_inv]
    refine inv_anti₀ (mul_pos (Real.sqrt_pos.2 he) (Real.sqrt_pos.2 ht)) ?_
    nlinarith [sq_nonneg (√‖E‖ - √t), Real.sq_sqrt he.le, Real.sq_sqrt ht.le]
  rw [setLIntegral_congr Ioc_ae_eq_Icc.symm]
  refine (setLIntegral_mono (by fun_prop) fun t ht => h1 t ht.1).trans (le_of_eq ?_)
  rw [lintegral_const_mul _ (by fun_prop), mul_right_comm]

end MathlibExt.KhesinClosed
