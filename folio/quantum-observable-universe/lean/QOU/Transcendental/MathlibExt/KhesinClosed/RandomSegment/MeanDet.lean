import QOU.Transcendental.MathlibExt.KhesinClosed.RandomSegment.HalfLe

/-!
# A point and a random segment: `mean_det`

One step towards `random_inv`; see `RandomSegment.lean`.

Archimedean step: T3 mean_det
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- The mean of Gauss's density at one time. -/
lemma mean_det {r : ℝ} (hr : 1 ≤ r) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ (E v : E3) (t : ℝ), E ≠ 0 → 0 < t →
    ∫⁻ w in Metric.closedBall (0 : E3) r,
        ENNReal.ofReal (|det3 (E - t • w) v w| / ‖E - t • w‖ ^ 3) ≤
      C * ENNReal.ofReal (‖E ⨯₃ v‖ / (‖E‖ + t) ^ 3) := by
  obtain ⟨C, hC, h⟩ := mean_inv_sq r
  have hV := (measure_closedBall_lt_top (μ := (volume : Measure E3)) (x := 0) (r := r)).ne
  refine ⟨ENNReal.ofReal (192 * r) * volume (Metric.closedBall (0 : E3) r) +
    ENNReal.ofReal (81 * r ^ 3) * C, ENNReal.add_ne_top.2 ⟨ENNReal.mul_ne_top ENNReal.ofReal_ne_top
      hV, ENNReal.mul_ne_top ENNReal.ofReal_ne_top hC⟩, fun E v t hE ht => ?_⟩
  have he : 0 < ‖E‖ := norm_pos_iff.2 hE
  have hN := norm_nonneg (E ⨯₃ v)
  rw [add_mul]
  rcases le_or_gt (2 * r * t) ‖E‖ with h1 | h1
  · refine le_trans ?_ le_self_add
    have h2 : ∀ w ∈ Metric.closedBall (0 : E3) r,
        ENNReal.ofReal (|det3 (E - t • w) v w| / ‖E - t • w‖ ^ 3) ≤
          ENNReal.ofReal (192 * r) * ENNReal.ofReal (‖E ⨯₃ v‖ / (‖E‖ + t) ^ 3) := fun w hw => by
      rw [mem_closedBall_zero_iff] at hw
      rw [← ENNReal.ofReal_mul (by positivity)]
      refine ENNReal.ofReal_le_ofReal ?_
      have h3 := half_le ht hw h1
      have h4 : |det3 (E - t • w) v w| ≤ 3 * r * ‖E ⨯₃ v‖ := by
        rw [det3_sub_smul]
        have := mul_le_mul_of_nonneg_left hw hN
        linarith [abs_det3_le E v w]
      have h5 : (‖E‖ + t) / 4 ≤ ‖E - t • w‖ := by nlinarith
      calc |det3 (E - t • w) v w| / ‖E - t • w‖ ^ 3
          ≤ 3 * r * ‖E ⨯₃ v‖ / ((‖E‖ + t) / 4) ^ 3 :=
            div_le_div₀ (by positivity) h4 (by positivity) (pow_le_pow_left₀ (by positivity) h5 3)
        _ = _ := by field_simp; ring
    refine (setLIntegral_mono measurable_const h2).trans ?_
    rw [setLIntegral_const, mul_right_comm]
  · refine le_trans ?_ le_add_self
    have h2 : ∀ w : E3, ENNReal.ofReal (|det3 (E - t • w) v w| / ‖E - t • w‖ ^ 3) ≤
        ENNReal.ofReal (3 * ‖E ⨯₃ v‖ * t⁻¹) * ENNReal.ofReal (‖E - t • w‖⁻¹ ^ 2) := fun w => by
      rw [← ENNReal.ofReal_mul (by positivity)]
      refine ENNReal.ofReal_le_ofReal ?_
      have h3 : t * |det3 (E - t • w) v w| ≤ 3 * (‖E ⨯₃ v‖ * ‖E - t • w‖) := by
        have := abs_det3_le E v (E - t • w)
        rwa [← abs_neg (det3 E v _), ← det3_mul_time, abs_mul, abs_of_pos ht] at this
      rcases (norm_nonneg (E - t • w)).eq_or_lt with h4 | h4
      · rw [← h4]; simp
      · rw [div_le_iff₀ (by positivity), inv_pow]
        have h5 : |det3 (E - t • w) v w| ≤ t⁻¹ * (3 * (‖E ⨯₃ v‖ * ‖E - t • w‖)) := by
          rw [le_inv_mul_iff₀ ht]; exact h3
        refine h5.trans (le_of_eq ?_)
        field_simp
    refine (lintegral_mono h2).trans ?_
    rw [lintegral_const_mul _ (measurable_inv_sq E t)]
    refine (mul_le_mul_left' (h E t ht) _).trans ?_
    rw [← mul_assoc, mul_right_comm (ENNReal.ofReal _) C]
    refine mul_le_mul_right' ?_ C
    rw [← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity)]
    refine ENNReal.ofReal_le_ofReal ?_
    have h6 : ‖E‖ + t ≤ 3 * r * t := by nlinarith
    have h7 : (‖E‖ + t) ^ 3 ≤ (3 * r * t) ^ 3 := pow_le_pow_left₀ (by positivity) h6 3
    calc 3 * ‖E ⨯₃ v‖ * t⁻¹ * t⁻¹ ^ 2 = 81 * r ^ 3 * (‖E ⨯₃ v‖ / (3 * r * t) ^ 3) := by
          field_simp; ring
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (div_le_div_of_nonneg_left hN (by positivity) h7) (by positivity)

end MathlibExt.KhesinClosed
