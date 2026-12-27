import QOU.Transcendental.MathlibExt.KhesinClosed.RandomSegment
import QOU.Transcendental.MathlibExt.KhesinClosed.TwoCurves

/-!
# A curve turns around a point by a bounded angle

For a curve with a bounded second derivative that does not come back close to itself, the integral
of `|E × u'| / |E|²`, where `E` points from a point `p` to the curve, is bounded uniformly in `p`.
The integral of `|E|^(-1/2)` is bounded as well (`exists_angle_le`).

Archimedean step: T3 exists_angle_le
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- The distance from `p`, near the closest point. -/
lemma dist_lower {c d σ : ℝ} {E : E3} (hd : d ≤ ‖E‖) (h : c * |σ| ≤ ‖E‖ + d) :
    (2 * d + c * |σ|) / 4 ≤ ‖E‖ := by linarith

/-- The cross product, near the closest point. -/
lemma cross_upper {K σ : ℝ} {E E₀ v v₀ : E3} (hK : 0 ≤ K)
    (hv : ‖v‖ ≤ K) (hv₀ : ‖v₀‖ ≤ K) (h1 : ‖E - E₀ - σ • v₀‖ ≤ K * σ ^ 2)
    (h2 : ‖v - v₀‖ ≤ K * |σ|) : ‖E ⨯₃ v‖ ≤ 2 * K * ‖E₀‖ + 4 * K ^ 2 * σ ^ 2 := by
  have e : E ⨯₃ v = E₀ ⨯₃ v + (σ • v₀) ⨯₃ (v - v₀) + (E - E₀ - σ • v₀) ⨯₃ v := by
    simp only [map_sub, LinearMap.sub_apply, map_smul, LinearMap.smul_apply, cross_self,
      smul_zero]
    abel
  rw [e]
  refine (norm_add₃_le).trans ?_
  have a1 := norm_cross_le E₀ v
  have a2 := norm_cross_le (σ • v₀) (v - v₀)
  have a3 := norm_cross_le (E - E₀ - σ • v₀) v
  have b1 := mul_le_mul_of_nonneg_left hv (norm_nonneg E₀)
  have b2 : ‖σ • v₀‖ * ‖v - v₀‖ ≤ (|σ| * K) * (K * |σ|) := by
    rw [norm_smul, Real.norm_eq_abs]
    exact mul_le_mul (mul_le_mul_of_nonneg_left hv₀ (abs_nonneg _)) h2 (norm_nonneg _)
      (by positivity)
  have b3 : ‖E - E₀ - σ • v₀‖ * ‖v‖ ≤ (K * σ ^ 2) * K :=
    mul_le_mul h1 hv (norm_nonneg _) (by positivity)
  have b4 : (|σ| * K) * (K * |σ|) = K ^ 2 * σ ^ 2 := by rw [← sq_abs σ]; ring
  nlinarith

/-- The bound for the integrand. -/
lemma angle_upper {K c d σ N e : ℝ} (hc : 0 < c) (hd : 0 < d) (hK : 0 ≤ K)
    (he : (2 * d + c * |σ|) / 4 ≤ e) (hN : N ≤ 2 * K * d + 4 * K ^ 2 * σ ^ 2) :
    N / e ^ 2 ≤ (16 * K / c) * (2 * d * c / (2 * d + c * |σ|) ^ 2) + 64 * K ^ 2 / c ^ 2 := by
  have hσ := abs_nonneg σ
  have h0 : 0 < 2 * d + c * |σ| := by positivity
  have h1 : 0 < e := lt_of_lt_of_le (by positivity) he
  have h2 : ((2 * d + c * |σ|) / 4) ^ 2 ≤ e ^ 2 := pow_le_pow_left₀ (by positivity) he 2
  calc N / e ^ 2 ≤ (2 * K * d + 4 * K ^ 2 * σ ^ 2) / ((2 * d + c * |σ|) / 4) ^ 2 :=
        div_le_div₀ (by positivity) hN (by positivity) h2
    _ = (16 * K / c) * (2 * d * c / (2 * d + c * |σ|) ^ 2) +
          64 * K ^ 2 * (σ ^ 2 / (2 * d + c * |σ|) ^ 2) := by field_simp; ring
    _ ≤ _ := by
        have h3 : σ ^ 2 / (2 * d + c * |σ|) ^ 2 ≤ (c ^ 2)⁻¹ := by
          rw [div_le_iff₀ (by positivity), inv_mul_eq_div, le_div_iff₀ (by positivity),
            ← sq_abs σ, ← mul_pow]
          exact pow_le_pow_left₀ (by positivity) (by linarith) 2
        have := mul_le_mul_of_nonneg_left h3 (by positivity : 0 ≤ 64 * K ^ 2)
        rw [div_eq_mul_inv (64 * K ^ 2)]
        linarith

lemma lintegral_sqrt_ne_top (L : ℝ) :
    ∫⁻ x in Icc (-L) L, ENNReal.ofReal (√|x|)⁻¹ ≠ ⊤ := by
  have hi : IntegrableOn (fun t : ℝ => t ^ (-(1 / 2) : ℝ)) (Ioc 0 |L|) :=
    (intervalIntegrable_iff_integrableOn_Ioc_of_le (abs_nonneg L)).1
      (intervalIntegral.intervalIntegrable_rpow' (by norm_num))
  let f : ℝ → ℝ := (Iic |L|).indicator fun t => t ^ (-(1 / 2) : ℝ)
  have h1 : IntegrableOn (fun x => f |x|) (Ioi 0) := by
    have h2 : IntegrableOn f (Ioi 0) := by
      rw [IntegrableOn, integrable_indicator_iff measurableSet_Iic, IntegrableOn,
        Measure.restrict_restrict measurableSet_Iic, inter_comm, Ioi_inter_Iic]
      exact hi
    exact h2.congr_fun (fun x hx => by rw [abs_of_pos hx]) measurableSet_Ioi
  have h1' : IntegrableOn (fun x => f |x|) (Iic 0) := by
    have h3 := (Measure.measurePreserving_neg (volume : Measure ℝ)).integrableOn_comp_preimage
      (MeasurableEquiv.neg ℝ).measurableEmbedding (f := fun x => f |x|) (s := Ioi 0)
    have h4 : (Neg.neg ⁻¹' Ioi (0 : ℝ)) = Iio 0 := by ext x; simp
    rw [h4] at h3
    refine (integrableOn_Iic_iff_integrableOn_Iio).2 ((h3.2 h1).congr_fun (fun x _ => ?_)
      measurableSet_Iio)
    simp only [Function.comp_apply, abs_neg]
  have h5 : Integrable fun x => f |x| := by
    rw [← integrableOn_univ, ← Iic_union_Ioi (a := (0 : ℝ))]; exact h1'.union h1
  have h2 := h5.lintegral_lt_top
  refine ((setLIntegral_mono' measurableSet_Icc fun x hx => ?_).trans
    (setLIntegral_le_lintegral (Icc (-L) L) fun x => ENNReal.ofReal (f |x|))).trans_lt h2 |>.ne
  have h3 : |x| ≤ |L| := (abs_le.2 hx).trans (le_abs_self L)
  simp only [f]
  rw [indicator_of_mem (by exact h3), Real.rpow_neg (abs_nonneg _), ← Real.sqrt_eq_rpow]

/-- **A curve turns around a point by a bounded angle.** -/
theorem exists_angle_le {K c : ℝ} (hc : 0 < c) (hK : 0 ≤ K) (L₀ : ℝ) :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ (L : ℝ) (u u' u'' : ℝ → E3), L ≤ L₀ → Tame K L u u' u'' →
      (∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 L, c * |s - t| ≤ ‖u s - u t‖) → ∀ p : E3,
        (∀ s ∈ Icc 0 L, u s ≠ p) →
        ∫⁻ s in Icc 0 L, (ENNReal.ofReal (‖(u s - p) ⨯₃ u' s‖ / ‖u s - p‖ ^ 2) +
          ENNReal.ofReal (√‖u s - p‖)⁻¹) ≤ C := by
  let φ : ℝ → ℝ≥0∞ := fun x => ENNReal.ofReal (√|x|)⁻¹
  have hφm : Measurable φ := by fun_prop
  refine ⟨ENNReal.ofReal (16 * K / c) * 2 + ENNReal.ofReal (64 * K ^ 2 / c ^ 2) *
      volume (Icc 0 L₀) + ENNReal.ofReal (√(c / 4))⁻¹ * ∫⁻ x in Icc (-L₀) L₀, φ x,
    ENNReal.add_ne_top.2 ⟨ENNReal.add_ne_top.2 ⟨ENNReal.mul_ne_top ENNReal.ofReal_ne_top (by simp),
      ENNReal.mul_ne_top ENNReal.ofReal_ne_top measure_Icc_lt_top.ne⟩,
        ENNReal.mul_ne_top ENNReal.ofReal_ne_top (lintegral_sqrt_ne_top L₀)⟩,
      fun L u u' u'' hL hu hsep p hp => ?_⟩
  rcases lt_or_ge L 0 with h0 | h0
  · rw [Icc_eq_empty (not_le.2 h0)]; simp
  have huc : ContinuousOn u (Icc 0 L) := fun s hs => (hu.du s hs).continuousWithinAt
  obtain ⟨s₀, hs₀, hmin⟩ := isCompact_Icc.exists_isMinOn (nonempty_Icc.2 h0)
    (huc.sub (continuousOn_const (c := p))).norm
  have hd : 0 < ‖u s₀ - p‖ := norm_pos_iff.2 (sub_ne_zero.2 (hp s₀ hs₀))
  set d := ‖u s₀ - p‖
  let ψ : ℝ → ℝ≥0∞ := fun x => ENNReal.ofReal (2 * d * c / (2 * d + c * |x|) ^ 2)
  have hψm : Measurable ψ := by fun_prop
  have key : ∀ s ∈ Icc 0 L, s ≠ s₀ → ENNReal.ofReal (‖(u s - p) ⨯₃ u' s‖ / ‖u s - p‖ ^ 2) +
      ENNReal.ofReal (√‖u s - p‖)⁻¹ ≤ ENNReal.ofReal (16 * K / c) * ψ (s - s₀) +
        ENNReal.ofReal (64 * K ^ 2 / c ^ 2) + ENNReal.ofReal (√(c / 4))⁻¹ * φ (s - s₀) := by
    intro s hs hne
    have h1 : d ≤ ‖u s - p‖ := hmin hs
    have h2 : c * |s - s₀| ≤ ‖u s - p‖ + d := (hsep s hs s₀ hs₀).trans (by
      have := norm_sub_le (u s - p) (u s₀ - p)
      rwa [sub_sub_sub_cancel_right] at this)
    have h3 := dist_lower h1 h2
    obtain ⟨t1, t2⟩ : ‖u s - u s₀ - (s - s₀) • u' s₀‖ ≤ K * (s - s₀) ^ 2 ∧
        ‖u' s - u' s₀‖ ≤ K * |s - s₀| := by
      have := taylor_le (convex_Icc 0 L) hu.du hu.du' hu.bu' hs hs₀
      exact ⟨this.2 s₀ right_mem_uIcc, this.1⟩
    have h4 := cross_upper (E := u s - p) (E₀ := u s₀ - p) hK (hu.bu s hs) (hu.bu s₀ hs₀)
      (by rwa [sub_sub_sub_cancel_right]) t2
    refine add_le_add ?_ ?_
    · rw [← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_add (by positivity)
        (by positivity)]
      exact ENNReal.ofReal_le_ofReal (angle_upper hc hd hK h3 h4)
    · rw [← ENNReal.ofReal_mul (by positivity)]
      refine ENNReal.ofReal_le_ofReal ?_
      rw [← mul_inv, ← Real.sqrt_mul (by positivity)]
      have h6 := abs_pos.2 (sub_ne_zero.2 hne)
      exact inv_anti₀ (Real.sqrt_pos.2 (by positivity)) (Real.sqrt_le_sqrt (by linarith))
  have hae : ∀ᵐ s : ℝ, s ≠ s₀ := (countable_singleton s₀).ae_notMem _
  have i1 : ∫⁻ s in Icc 0 L, ψ (s - s₀) ≤ 2 := by
    refine (setLIntegral_le_lintegral _ _).trans ?_
    rw [lintegral_sub_right_eq_self ψ s₀]
    exact lintegral_scale_le (by positivity) hc.le
  have i2 : ∫⁻ s in Icc 0 L, φ (s - s₀) ≤ ∫⁻ x in Icc (-L₀) L₀, φ x := by
    rw [← lintegral_indicator measurableSet_Icc, ← lintegral_indicator measurableSet_Icc,
      ← lintegral_sub_right_eq_self ((Icc (-L₀) L₀).indicator φ) s₀]
    refine lintegral_mono fun s => ?_
    by_cases hs : s ∈ Icc 0 L
    · rw [indicator_of_mem hs, indicator_of_mem]
      exact ⟨by linarith [hs.1, hs₀.2], by linarith [hs.2, hs₀.1]⟩
    · rw [indicator_of_notMem hs]; exact zero_le _
  calc _ ≤ ∫⁻ s in Icc 0 L, (ENNReal.ofReal (16 * K / c) * ψ (s - s₀) +
        ENNReal.ofReal (64 * K ^ 2 / c ^ 2) + ENNReal.ofReal (√(c / 4))⁻¹ * φ (s - s₀)) :=
        lintegral_mono_ae ((ae_restrict_iff' measurableSet_Icc).2
          (hae.mono fun s h1 hs => key s hs h1))
    _ = ENNReal.ofReal (16 * K / c) * (∫⁻ s in Icc 0 L, ψ (s - s₀)) +
          ENNReal.ofReal (64 * K ^ 2 / c ^ 2) * volume (Icc 0 L) +
            ENNReal.ofReal (√(c / 4))⁻¹ * ∫⁻ s in Icc 0 L, φ (s - s₀) := by
        have m1 : Measurable fun s => ψ (s - s₀) := hψm.comp (measurable_id.sub_const _)
        have m2 : Measurable fun s => φ (s - s₀) := hφm.comp (measurable_id.sub_const _)
        rw [lintegral_add_left ((m1.const_mul _).add_const _), lintegral_add_left (m1.const_mul _),
          lintegral_const_mul _ m1, lintegral_const_mul _ m2, setLIntegral_const]
    _ ≤ _ := by
        have := measure_mono (μ := volume) (Icc_subset_Icc_right (a := (0 : ℝ)) hL)
        gcongr


end MathlibExt.KhesinClosed
