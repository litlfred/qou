import QOU.Transcendental.MathlibExt.KhesinClosed.PlanarIntegrals
import QOU.Transcendental.MathlibExt.KhesinClosed.NearPair
import QOU.Transcendental.MathlibExt.KhesinClosed.Cones

/-!
# A point and a random segment

The segment starts at the distance `E` from a point that moves with the velocity `v`, and its
direction `w` is random in a ball. The mean over `w` of Gauss's density, integrated along the
segment, is at most a constant times `|E × v| / |E|²` (`random_det`). The mean of the inverse of the
distance is at most a constant times `|E|^(-1/2)` (`random_inv`).

Archimedean step: T3 random_det
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

lemma det3_sub_smul (E v w : E3) (t : ℝ) : det3 (E - t • w) v w = det3 E v w := by
  simp only [det3_expand, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring

lemma det3_mul_time (E v w : E3) (t : ℝ) : t * det3 (E - t • w) v w = -det3 E v (E - t • w) := by
  simp only [det3_expand, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring

lemma measurable_inv_sq (E : E3) (t : ℝ) :
    Measurable fun w : E3 => ENNReal.ofReal (‖E - t • w‖⁻¹ ^ 2) := by fun_prop

/-- The mean of the inverse square. -/
lemma mean_inv_sq (r : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ (E : E3) (t : ℝ), 0 < t →
    ∫⁻ w in Metric.closedBall (0 : E3) r, ENNReal.ofReal (‖E - t • w‖⁻¹ ^ 2) ≤
      ENNReal.ofReal (t⁻¹ ^ 2) * C := by
  refine ⟨ENNReal.ofReal (36 * Real.pi) * (1 + volume (Metric.closedBall (0 : E3) r)),
    ENNReal.mul_ne_top ENNReal.ofReal_ne_top (ENNReal.add_ne_top.2
      ⟨ENNReal.one_ne_top, measure_closedBall_lt_top.ne⟩), fun E t ht => ?_⟩
  have hp := Real.pi_pos
  have h : ∀ w : E3, ENNReal.ofReal (‖E - t • w‖⁻¹ ^ 2) ≤ ENNReal.ofReal (t⁻¹ ^ 2) *
      (ENNReal.ofReal (36 * Real.pi) * ENNReal.ofReal (AsymptoticLinking.ker (w - t⁻¹ • E))) :=
          fun w => by
    rw [← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity)]
    refine ENNReal.ofReal_le_ofReal ?_
    have h1 : E - t • w = (-t) • (w - t⁻¹ • E) := by
      rw [smul_sub, smul_smul, neg_mul, mul_inv_cancel₀ ht.ne', neg_smul, neg_smul, one_smul]
      abel
    rw [h1, norm_smul, norm_neg, Real.norm_of_nonneg ht.le, mul_inv, mul_pow, AsymptoticLinking.ker]
    refine mul_le_mul_of_nonneg_left ?_ (by positivity)
    set z := w - t⁻¹ • E
    have h2 : nrm z ≤ 3 * ‖z‖ := nrm_le z
    rcases (norm_nonneg z).eq_or_lt with h3 | h3
    · rw [← h3]; simp only [_root_.inv_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
        zero_pow]
      have := nrm_nonneg z
      positivity
    · have h4 : 0 < nrm z := h3.trans_le (norm_le_nrm z)
      have h5 : ‖z‖⁻¹ ≤ 3 * (nrm z)⁻¹ := by
        rw [← div_eq_mul_inv, le_div_iff₀ h4, inv_mul_le_iff₀ h3]; linarith
      calc ‖z‖⁻¹ ^ 2 ≤ (3 * (nrm z)⁻¹) ^ 2 := pow_le_pow_left₀ (by positivity) h5 2
        _ = _ := by field_simp; ring
  refine (lintegral_mono h).trans ?_
  have hm : Measurable fun w : E3 => ENNReal.ofReal (AsymptoticLinking.ker (w - t⁻¹ • E)) :=
    (measurable_ker.comp (measurable_id.sub_const _)).ennreal_ofReal
  rw [lintegral_const_mul _ (hm.const_mul _), lintegral_const_mul _ hm]
  exact mul_le_mul_left' (mul_le_mul_left' (lintegral_ker_le _ _) _) _

/-- Near the start of the segment the distance is at least half of `|E|`. -/
lemma half_le {E w : E3} {r t : ℝ} (ht : 0 < t) (hw : ‖w‖ ≤ r)
    (h : 2 * r * t ≤ ‖E‖) : ‖E‖ / 2 ≤ ‖E - t • w‖ := by
  have h1 := norm_sub_norm_le E (t • w)
  rw [norm_smul, Real.norm_of_nonneg ht.le] at h1
  nlinarith [mul_le_mul_of_nonneg_left hw ht.le]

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

/-- `∫ (e + t)⁻³ dt ≤ e⁻²`. -/
lemma lintegral_cube_le {e : ℝ} (he : 0 < e) :
    ∫⁻ t in Icc (0 : ℝ) 1, ENNReal.ofReal ((e + t) ^ 3)⁻¹ ≤ ENNReal.ofReal (e ^ 2)⁻¹ := by
  have hd : ∀ t ∈ uIcc (0 : ℝ) 1, HasDerivAt (fun t => -((e + t) ^ 2)⁻¹ / 2) ((e + t) ^ 3)⁻¹ t :=
    fun t ht => by
      rw [uIcc_of_le zero_le_one] at ht
      have h0 : e + t ≠ 0 := by linarith [ht.1]
      have h1 : HasDerivAt (fun t => (e + t) ^ 2) (2 * (e + t)) t := by
        simpa using ((hasDerivAt_id t).const_add e).pow 2
      refine ((h1.inv (pow_ne_zero 2 h0)).neg.div_const 2).congr_deriv ?_
      field_simp
  have hc : ContinuousOn (fun t => ((e + t) ^ 3)⁻¹) (uIcc 0 1) :=
    ContinuousOn.inv₀ (by fun_prop) fun t ht => by
      rw [uIcc_of_le zero_le_one] at ht
      have : 0 < e + t := by linarith [ht.1]
      positivity
  rw [setLIntegral_congr Ioc_ae_eq_Icc.symm, ← ofReal_integral_eq_lintegral_ofReal
    ((intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one).1 hc.intervalIntegrable)
    ((ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall fun t ht => by
      have := ht.1
      change 0 ≤ ((e + t) ^ 3)⁻¹
      positivity)), ← intervalIntegral.integral_of_le zero_le_one,
    intervalIntegral.integral_eq_sub_of_hasDerivAt hd hc.intervalIntegrable]
  refine ENNReal.ofReal_le_ofReal ?_
  have h1 : 0 < ((e + 1) ^ 2)⁻¹ := by positivity
  have h2 : 0 < (e ^ 2)⁻¹ := by positivity
  rw [add_zero]; linarith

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
  exact mul_le_mul_left' (lintegral_cube_le (norm_pos_iff.2 hE)) _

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
    refine (h E t hE ht).trans (mul_le_mul_left' (ENNReal.ofReal_le_ofReal ?_) _)
    rw [Real.rpow_neg ht.le, ← Real.sqrt_eq_rpow, ← mul_inv]
    refine inv_anti₀ (mul_pos (Real.sqrt_pos.2 he) (Real.sqrt_pos.2 ht)) ?_
    nlinarith [sq_nonneg (√‖E‖ - √t), Real.sq_sqrt he.le, Real.sq_sqrt ht.le]
  rw [setLIntegral_congr Ioc_ae_eq_Icc.symm]
  refine (setLIntegral_mono (by fun_prop) fun t ht => h1 t ht.1).trans (le_of_eq ?_)
  rw [lintegral_const_mul _ (by fun_prop), mul_right_comm]

end MathlibExt.KhesinClosed
