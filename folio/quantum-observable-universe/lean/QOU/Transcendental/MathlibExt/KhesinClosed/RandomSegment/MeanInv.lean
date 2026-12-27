import QOU.Transcendental.MathlibExt.KhesinClosed.RandomSegment.MeanDet

/-!
# A point and a random segment: `mean_inv`

One step towards `random_inv`; see `RandomSegment.lean`.

Archimedean step: T3 mean_inv
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- The mean of the inverse distance at one time. -/
lemma mean_inv {r : ℝ} (hr : 1 ≤ r) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ (E : E3) (t : ℝ), E ≠ 0 → 0 < t →
    ∫⁻ w in Metric.closedBall (0 : E3) r, ENNReal.ofReal ‖E - t • w‖⁻¹ ≤
      C * ENNReal.ofReal (‖E‖ + t)⁻¹ := by
  obtain ⟨C, hC, h⟩ := mean_inv_sq r
  have hV := (measure_closedBall_lt_top (μ := (volume : Measure E3)) (x := 0) (r := r)).ne
  refine ⟨ENNReal.ofReal 4 * volume (Metric.closedBall (0 : E3) r) +
    ENNReal.ofReal (3 * r) * (volume (Metric.closedBall (0 : E3) r) + C),
      ENNReal.add_ne_top.2 ⟨ENNReal.mul_ne_top ENNReal.ofReal_ne_top
      hV, ENNReal.mul_ne_top ENNReal.ofReal_ne_top (ENNReal.add_ne_top.2 ⟨hV, hC⟩)⟩,
        fun E t hE ht => ?_⟩
  have he : 0 < ‖E‖ := norm_pos_iff.2 hE
  rw [add_mul]
  rcases le_or_gt (2 * r * t) ‖E‖ with h1 | h1
  · refine le_trans ?_ le_self_add
    have h2 : ∀ w ∈ Metric.closedBall (0 : E3) r, ENNReal.ofReal ‖E - t • w‖⁻¹ ≤
        ENNReal.ofReal 4 * ENNReal.ofReal (‖E‖ + t)⁻¹ := fun w hw => by
      rw [mem_closedBall_zero_iff] at hw
      rw [← ENNReal.ofReal_mul (by positivity)]
      refine ENNReal.ofReal_le_ofReal ?_
      have h5 : (‖E‖ + t) / 4 ≤ ‖E - t • w‖ := by nlinarith [half_le ht hw h1]
      calc ‖E - t • w‖⁻¹ ≤ ((‖E‖ + t) / 4)⁻¹ := inv_anti₀ (by positivity) h5
        _ = _ := by rw [inv_div]; rfl
    refine (setLIntegral_mono measurable_const h2).trans ?_
    rw [setLIntegral_const, mul_right_comm]
  · refine le_trans ?_ le_add_self
    have h2 : ∀ w : E3, ENNReal.ofReal ‖E - t • w‖⁻¹ ≤ ENNReal.ofReal t⁻¹ * 1 +
        ENNReal.ofReal t * ENNReal.ofReal (‖E - t • w‖⁻¹ ^ 2) := fun w => by
      rw [mul_one, ← ENNReal.ofReal_mul ht.le, ← ENNReal.ofReal_add (by positivity)
        (by positivity)]
      refine ENNReal.ofReal_le_ofReal ?_
      set a := ‖E - t • w‖⁻¹
      have h3 : 0 ≤ t⁻¹ * (1 - t * a) ^ 2 := by positivity
      have h4 : t⁻¹ * (1 - t * a) ^ 2 = t⁻¹ - 2 * a + t * a ^ 2 := by field_simp; ring
      have h5 : 0 ≤ a := by positivity
      linarith
    refine (lintegral_mono h2).trans ?_
    rw [lintegral_add_left measurable_const, lintegral_const_mul _ (measurable_inv_sq E t),
      setLIntegral_const, mul_one]
    have h6 : ‖E‖ + t ≤ 3 * r * t := by nlinarith
    have h7 : ENNReal.ofReal t⁻¹ ≤ ENNReal.ofReal (3 * r) * ENNReal.ofReal (‖E‖ + t)⁻¹ := by
      rw [← ENNReal.ofReal_mul (by positivity)]
      refine ENNReal.ofReal_le_ofReal ?_
      rw [← div_eq_mul_inv, le_div_iff₀ (by positivity), inv_mul_le_iff₀ ht]
      linarith
    calc ENNReal.ofReal t⁻¹ * volume (Metric.closedBall (0 : E3) r) + ENNReal.ofReal t *
          ∫⁻ w in Metric.closedBall (0 : E3) r, ENNReal.ofReal (‖E - t • w‖⁻¹ ^ 2)
        ≤ ENNReal.ofReal t⁻¹ * volume (Metric.closedBall (0 : E3) r) + ENNReal.ofReal t *
          (ENNReal.ofReal (t⁻¹ ^ 2) * C) := by gcongr; exact h E t ht
      _ = ENNReal.ofReal t⁻¹ * (volume (Metric.closedBall (0 : E3) r) + C) := by
          rw [← mul_assoc, ← ENNReal.ofReal_mul ht.le, mul_add]
          congr 3; field_simp
      _ ≤ _ := by rw [mul_right_comm]; exact mul_le_mul_right' h7 _

end MathlibExt.KhesinClosed
