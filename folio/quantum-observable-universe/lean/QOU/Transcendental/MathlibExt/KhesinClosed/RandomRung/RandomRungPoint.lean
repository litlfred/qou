import QOU.Transcendental.MathlibExt.KhesinClosed.RandomRung.MeasurableRungU

/-!
# A curve and a random segment: `random_rung_point`

One step towards `random_rung`; see `RandomRung.lean`.

Archimedean step: T3 random_rung_point
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

noncomputable section

/-- The mean over the segments, for one point of the curve. -/
lemma random_rung_point {r : ℝ} (hr : 1 ≤ r) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ E v q : E3, E ≠ 0 →
    ‖q‖ ≤ r → ∫⁻ m in Metric.closedBall (0 : E3) r, ∫⁻ t in Icc (0 : ℝ) 1, rungU E v (m - q) t ≤
      C * turnJ E v := by
  have hr2 : 1 ≤ 2 * r := by linarith
  obtain ⟨C, hC, h1⟩ := random_det hr2
  obtain ⟨D, hD, h2⟩ := random_inv hr2
  refine ⟨C + D, ENNReal.add_ne_top.2 ⟨hC, hD⟩, fun E v q hE hq => ?_⟩
  have hU : Measurable fun p : E3 × ℝ => rungU E v p.1 p.2 :=
    measurable_rungU measurable_const measurable_const measurable_fst measurable_snd
  have hG : Measurable fun w : E3 => ∫⁻ t in Icc (0 : ℝ) 1, rungU E v w t :=
      hU.lintegral_prod_right'
  calc ∫⁻ m in Metric.closedBall (0 : E3) r, ∫⁻ t in Icc (0 : ℝ) 1, rungU E v (m - q) t
      ≤ ∫⁻ w in Metric.closedBall (0 : E3) (2 * r), ∫⁻ t in Icc (0 : ℝ) 1, rungU E v w t := by
        rw [← lintegral_indicator measurableSet_closedBall,
          ← lintegral_indicator measurableSet_closedBall, ← lintegral_sub_right_eq_self
            ((Metric.closedBall (0 : E3) (2 * r)).indicator _) q]
        refine lintegral_mono fun m => ?_
        by_cases hm : m ∈ Metric.closedBall (0 : E3) r
        · rw [indicator_of_mem hm, indicator_of_mem]
          rw [mem_closedBall_zero_iff] at hm ⊢
          linarith [norm_sub_le m q]
        · rw [indicator_of_notMem hm]; exact zero_le _
    _ = ∫⁻ t in Icc (0 : ℝ) 1, ∫⁻ w in Metric.closedBall (0 : E3) (2 * r), rungU E v w t :=
        lintegral_lintegral_swap hU.aemeasurable
    _ = (∫⁻ t in Icc (0 : ℝ) 1, ∫⁻ w in Metric.closedBall (0 : E3) (2 * r),
          ENNReal.ofReal (|det3 (E - t • w) v w| / ‖E - t • w‖ ^ 3)) + ENNReal.ofReal ‖v‖ *
        ∫⁻ t in Icc (0 : ℝ) 1, ∫⁻ w in Metric.closedBall (0 : E3) (2 * r),
          ENNReal.ofReal ‖E - t • w‖⁻¹ := by
        have m1 : Measurable fun p : ℝ × E3 => ENNReal.ofReal (|det3 (E - p.1 • p.2) v p.2| /
            ‖E - p.1 • p.2‖ ^ 3) := by
          have h3 : Measurable fun p : ℝ × E3 => E - p.1 • p.2 := by fun_prop
          exact ((continuous_abs.measurable.comp
              (measurable_det3 h3 measurable_const measurable_snd)).div
            (h3.norm.pow_const 3)).ennreal_ofReal
        have m2 : Measurable fun p : ℝ × E3 => ENNReal.ofReal ‖E - p.1 • p.2‖⁻¹ := by fun_prop
        have e : ∀ t, ∫⁻ w in Metric.closedBall (0 : E3) (2 * r), rungU E v w t =
            (∫⁻ w in Metric.closedBall (0 : E3) (2 * r),
              ENNReal.ofReal (|det3 (E - t • w) v w| / ‖E - t • w‖ ^ 3)) + ENNReal.ofReal ‖v‖ *
            ∫⁻ w in Metric.closedBall (0 : E3) (2 * r), ENNReal.ofReal ‖E - t • w‖⁻¹ := fun t => by
          rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
          exact lintegral_add_left (m1.comp (measurable_prodMk_left (x := t))) _
        simp_rw [e]
        rw [lintegral_add_left m1.lintegral_prod_right', lintegral_const_mul _
          m2.lintegral_prod_right']
    _ ≤ C * ENNReal.ofReal (‖E ⨯₃ v‖ / ‖E‖ ^ 2) +
          ENNReal.ofReal ‖v‖ * (D * ENNReal.ofReal (√‖E‖)⁻¹) :=
        add_le_add (h1 E v hE) (mul_le_mul_left' (h2 E hE) _)
    _ ≤ _ := by
        rw [turnJ, mul_add, mul_left_comm]
        exact add_le_add (mul_le_mul_right' le_self_add _) (mul_le_mul_right' le_add_self _)

end

end MathlibExt.KhesinClosed
