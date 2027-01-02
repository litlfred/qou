import QOU.Transcendental.MathlibExt.KhesinClosed.RandomSegment.LintegralCubeLe

/-!
# A point and a random segment: `random_det`

One step towards `random_inv`; see `RandomSegment.lean`.

Archimedean step: T3 random_det
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- **Gauss's density of a point and a random segment.** -/
theorem random_det {r : ℝ} (hr : 1 ≤ r) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ E v : E3, E ≠ 0 →
    ∫⁻ t in Icc (0 : ℝ) 1, ∫⁻ w in Metric.closedBall (0 : E3) r,
        ENNReal.ofReal (|det3 (E - t • w) v w| / ‖E - t • w‖ ^ 3) ≤
      C * ENNReal.ofReal (‖E ⨯₃ v‖ / ‖E‖ ^ 2) := by
  obtain ⟨C, hC, h⟩ := mean_det hr
  refine ⟨C, hC, fun E v hE => ?_⟩
  have h1 : ∀ t, 0 < t → ∫⁻ w in Metric.closedBall (0 : E3) r,
        ENNReal.ofReal (|det3 (E - t • w) v w| / ‖E - t • w‖ ^ 3) ≤
      C * ENNReal.ofReal ‖E ⨯₃ v‖ * ENNReal.ofReal ((‖E‖ + t) ^ 3)⁻¹ := fun t ht => by
    rw [mul_assoc, ← ENNReal.ofReal_mul (norm_nonneg _)]; exact h E v t hE ht
  rw [setLIntegral_congr Ioc_ae_eq_Icc.symm]
  refine (setLIntegral_mono (by fun_prop) fun t ht => h1 t ht.1).trans ?_
  rw [lintegral_const_mul _ (by fun_prop), setLIntegral_congr Ioc_ae_eq_Icc, div_eq_mul_inv,
    ENNReal.ofReal_mul (norm_nonneg _), ← mul_assoc]
  exact mul_le_mul_right (lintegral_cube_le (norm_pos_iff.2 hE)) _

end MathlibExt.KhesinClosed
