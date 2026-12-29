import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.Analysis.InnerProductSpace.Projection.Reflection
import Mathlib.MeasureTheory.Constructions.Pi

/-!
# Newton's theorem for the uniform ball in ℝ³

Analytic layer of the Lean instance of `FccBallSiteSumBound` (bean qou-ver3, block
`prop:fcc-site-sum-ball-limit`). Mathlib has the mean-value property only on the complex plane and no
shell theorem, so the ball potential is computed here directly.

* `newton_ball` (proved): for `R > 0` and every `x ∈ ℝ³`,
  `∫_{|y|<R} dy/|x − y| = 2π(R² − |x|²/3)` if `|x| ≤ R` and `4πR³/(3|x|)` otherwise
  (`ballPotential`), the integrand being integrable on the ball.

Route: a reflection takes `x` to the axis point `|x|·e₀` (Lebesgue measure is invariant under
linear isometries); coordinates `ℝ × (ℝ × ℝ)` and Tonelli split the ball into discs at height `z`;
each disc is done in polar coordinates, `2π(√((z−a)² + R² − z²) − |z − a|)`; the remaining
integral over `z ∈ [−R, R]` is elementary (fundamental theorem of calculus).

No measured value appears.

Archimedean step: T3 newton_ball
-/

open MeasureTheory Set Real

namespace QOU.Nuclear.FccBallCoulombLimit.Newton

/-- The axial integrand `g(z) = √(R² + a² − 2az) − |z − a|` (the disk integral at height `z`, over `2π`). -/
noncomputable def axialG (a R z : ℝ) : ℝ := √(R ^ 2 + a ^ 2 - 2 * a * z) - |z - a|

abbrev E3 := EuclideanSpace ℝ (Fin 3)

noncomputable def toCoord : E3 ≃ᵐ ℝ × (ℝ × ℝ) :=
  ((MeasurableEquiv.toLp 2 (Fin 3 → ℝ)).symm).trans ((MeasurableEquiv.piFinSuccAbove (fun _ => ℝ) 0).trans
    (MeasurableEquiv.prodCongr (MeasurableEquiv.refl ℝ) MeasurableEquiv.finTwoArrow))

/-- The unit vector `e₀`. -/
noncomputable def e0 : E3 := EuclideanSpace.single 0 1

/-- **Newton's ball potential, axial form.** -/
noncomputable def ballPotential (R r : ℝ) : ℝ :=
  if r ≤ R then 2 * π * (R ^ 2 - r ^ 2 / 3) else 4 * π * R ^ 3 / (3 * r)

/-- **Newton's theorem for the uniform ball**, Bochner form, with integrability. -/
theorem newton_ball (R : ℝ) (hR : 0 < R) (x : E3) :
    IntegrableOn (fun y => 1 / ‖x - y‖) (Metric.ball (0 : E3) R) ∧
      ∫ y in Metric.ball (0 : E3) R, 1 / ‖x - y‖ = ballPotential R ‖x‖ := by
  have intervalIntegrable_r_div_sqrt : ∀ (c s : ℝ), IntervalIntegrable (fun r : ℝ => r / √(c ^ 2 + r ^ 2)) volume 0 s := by
    intro c s
    refine (intervalIntegrable_const (c := (1:ℝ))).mono_fun' ((measurable_id.div (by fun_prop)).aestronglyMeasurable) ?_
    refine Filter.Eventually.of_forall fun r => ?_
    show ‖r / √(c ^ 2 + r ^ 2)‖ ≤ 1
    rw [Real.norm_eq_abs, abs_div, abs_of_nonneg (Real.sqrt_nonneg _)]
    rcases eq_or_lt_of_le (Real.sqrt_nonneg (c ^ 2 + r ^ 2)) with h | h
    · rw [← h]; simp
    · rw [div_le_one h, ← Real.sqrt_sq_eq_abs]
      exact Real.sqrt_le_sqrt (by nlinarith)
  have integral_r_div_sqrt : ∀ (c s : ℝ) (hs : 0 ≤ s), ∫ r in (0:ℝ)..s, r / √(c ^ 2 + r ^ 2) = √(c ^ 2 + s ^ 2) - |c| := by
    intro c s hs
    have h0 : √(c ^ 2 + 0 ^ 2) = |c| := by simp [Real.sqrt_sq_eq_abs]
    rw [← h0]
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hs
    · exact (Real.continuous_sqrt.comp (by fun_prop)).continuousOn
    · intro r hr
      have hr0 : 0 < r := hr.1
      have hpos : 0 < c ^ 2 + r ^ 2 := by positivity
      have := ((hasDerivAt_id r).pow 2 |>.const_add (c ^ 2)).sqrt hpos.ne'
      convert this using 1
      · rfl
      · simp; field_simp
    · exact intervalIntegrable_r_div_sqrt c s
  have lintegral_Ioo_r_div_sqrt : ∀ (c s : ℝ) (hs : 0 ≤ s), ∫⁻ r in Ioo (0:ℝ) s, ENNReal.ofReal (r / √(c ^ 2 + r ^ 2)) = ENNReal.ofReal (√(c ^ 2 + s ^ 2) - |c|) := by
    intro c s hs
    rw [← integral_r_div_sqrt c s hs, intervalIntegral.integral_of_le hs,
      setLIntegral_congr Ioo_ae_eq_Ioc]
    rw [ofReal_integral_eq_lintegral_ofReal]
    · exact (intervalIntegrable_iff_integrableOn_Ioc_of_le hs).mp (intervalIntegrable_r_div_sqrt c s)
    · refine (ae_restrict_iff' measurableSet_Ioc).mpr (Filter.Eventually.of_forall fun r hr => ?_)
      exact div_nonneg hr.1.le (Real.sqrt_nonneg _)
  have disk_lintegral : ∀ (c s : ℝ) (hs : 0 ≤ s), ∫⁻ q : ℝ × ℝ, Set.indicator {q : ℝ × ℝ | q.1 ^ 2 + q.2 ^ 2 < s ^ 2} (fun q => ENNReal.ofReal (1 / √(c ^ 2 + (q.1 ^ 2 + q.2 ^ 2)))) q = ENNReal.ofReal (2 * π * (√(c ^ 2 + s ^ 2) - |c|)) := by
    intro c s hs
    rw [← lintegral_comp_polarCoord_symm, polarCoord_target]
    have key : ∀ p : ℝ × ℝ, p ∈ Ioi (0:ℝ) ×ˢ Ioo (-π) π →
        ENNReal.ofReal p.1 • Set.indicator {q : ℝ × ℝ | q.1 ^ 2 + q.2 ^ 2 < s ^ 2}
          (fun q => ENNReal.ofReal (1 / √(c ^ 2 + (q.1 ^ 2 + q.2 ^ 2)))) (polarCoord.symm p) =
        Set.indicator (Iio s) (fun r => ENNReal.ofReal (r / √(c ^ 2 + r ^ 2))) p.1 * 1 := by
      rintro ⟨r, θ⟩ ⟨hr, -⟩
      simp only [mem_Ioi] at hr
      have h2 : (r * Real.cos θ) ^ 2 + (r * Real.sin θ) ^ 2 = r ^ 2 := by
        nlinarith [Real.cos_sq_add_sin_sq θ]
      simp only [polarCoord_symm_apply, Set.indicator, mem_setOf_eq, h2, mem_Iio, mul_one,
        smul_eq_mul]
      by_cases hrs : r < s
      · have : r ^ 2 < s ^ 2 := by nlinarith
        simp only [this, hrs, if_true]
        rw [← ENNReal.ofReal_mul hr.le]; congr 1; ring
      · have : ¬ r ^ 2 < s ^ 2 := by intro h; exact hrs (by nlinarith)
        simp [this, hrs]
    rw [setLIntegral_congr_fun (measurableSet_Ioi.prod measurableSet_Ioo) key,
      Measure.volume_eq_prod, ← Measure.prod_restrict]
    have hF : AEMeasurable (Set.indicator (Iio s) (fun r : ℝ => ENNReal.ofReal (r / √(c ^ 2 + r ^ 2))))
        (volume.restrict (Ioi (0:ℝ))) :=
      (Measurable.indicator (measurable_id.div (by fun_prop)).ennreal_ofReal measurableSet_Iio).aemeasurable
    have hprod := lintegral_prod_mul (μ := volume.restrict (Ioi (0:ℝ)))
      (ν := volume.restrict (Ioo (-π) π)) hF (aemeasurable_const (b := (1 : ENNReal)))
    try simp only at hprod
    rw [hprod, lintegral_indicator measurableSet_Iio, Measure.restrict_restrict measurableSet_Iio,
      Iio_inter_Ioi, lintegral_Ioo_r_div_sqrt c s hs, lintegral_const, Measure.restrict_apply_univ,
      Real.volume_Ioo, one_mul, ← ENNReal.ofReal_mul (by
        have := Real.sqrt_le_sqrt (show c ^ 2 ≤ c ^ 2 + s ^ 2 by nlinarith)
        rw [Real.sqrt_sq_eq_abs] at this; linarith)]
    congr 1; ring
  have integral_abs_sub : ∀ (a R : ℝ) (ha : 0 ≤ a) (hR : 0 < R), ∫ z in (-R)..R, |z - a| = if a ≤ R then R ^ 2 + a ^ 2 else 2 * a * R := by
    intro a R ha hR
    split_ifs with h
    · rw [← intervalIntegral.integral_add_adjacent_intervals (b := a)
        (by apply Continuous.intervalIntegrable; fun_prop)
        (by apply Continuous.intervalIntegrable; fun_prop)]
      have e1 : ∫ z in (-R)..a, |z - a| = ∫ z in (-R)..a, (a - z) := by
        apply intervalIntegral.integral_congr
        intro z hz; rw [Set.uIcc_of_le (by linarith)] at hz
        show |z - a| = a - z
        rw [abs_of_nonpos (by linarith [hz.2])]; ring
      have e2 : ∫ z in a..R, |z - a| = ∫ z in a..R, (z - a) := by
        apply intervalIntegral.integral_congr
        intro z hz; rw [Set.uIcc_of_le h] at hz
        show |z - a| = z - a
        rw [abs_of_nonneg (by linarith [hz.1])]
      rw [e1, e2, intervalIntegral.integral_sub intervalIntegral.intervalIntegrable_id intervalIntegrable_const,
        intervalIntegral.integral_sub intervalIntegrable_const intervalIntegral.intervalIntegrable_id]
      simp only [intervalIntegral.integral_const, integral_id, smul_eq_mul]
      ring
    · have e1 : ∫ z in (-R)..R, |z - a| = ∫ z in (-R)..R, (a - z) := by
        apply intervalIntegral.integral_congr
        intro z hz; rw [Set.uIcc_of_le (by linarith)] at hz
        show |z - a| = a - z
        rw [abs_of_nonpos (by linarith [hz.2])]; ring
      rw [e1, intervalIntegral.integral_sub intervalIntegrable_const intervalIntegral.intervalIntegrable_id]
      simp only [intervalIntegral.integral_const, integral_id, smul_eq_mul]
      ring
  have integral_sqrt_lin : ∀ (a R : ℝ) (ha : 0 < a) (hR : 0 < R), 3 * a * ∫ z in (-R)..R, √(R ^ 2 + a ^ 2 - 2 * a * z) = (R + a) ^ 3 - |R - a| ^ 3 := by
    intro a R ha hR
    have hF : ∀ z ∈ Set.Ioo (-R) R, HasDerivAt
        (fun z => -((R ^ 2 + a ^ 2 - 2 * a * z) * √(R ^ 2 + a ^ 2 - 2 * a * z)) / (3 * a))
        (√(R ^ 2 + a ^ 2 - 2 * a * z)) z := by
      intro z hz
      have hu : 0 < R ^ 2 + a ^ 2 - 2 * a * z := by
        nlinarith [sq_nonneg (R - a), mul_pos ha (sub_pos.2 hz.2)]
      have hlin : HasDerivAt (fun z => R ^ 2 + a ^ 2 - 2 * a * z) (-(2 * a)) z := by
        simpa using ((hasDerivAt_id z).const_mul (2 * a)).const_sub (R ^ 2 + a ^ 2)
      have := ((hlin.mul (hlin.sqrt hu.ne')).neg).div_const (3 * a)
      convert this using 1
      have hs : 0 < √(R ^ 2 + a ^ 2 - 2 * a * z) := Real.sqrt_pos.mpr hu
      have h2 := Real.sq_sqrt hu.le
      generalize √(R ^ 2 + a ^ 2 - 2 * a * z) = S at h2 hs ⊢
      rw [← h2]
      field_simp
      ring
    have hint := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le (by linarith)
      (by apply Continuous.continuousOn; fun_prop) hF
      (by apply Continuous.intervalIntegrable; fun_prop)
    rw [hint]
    have e1 : R ^ 2 + a ^ 2 - 2 * a * R = (R - a) ^ 2 := by ring
    have e2 : R ^ 2 + a ^ 2 - 2 * a * -R = (R + a) ^ 2 := by ring
    simp only [e1, e2, Real.sqrt_sq_eq_abs, abs_of_pos (by linarith : 0 < R + a)]
    field_simp
    rw [← sq_abs (R - a)]; ring
  have axialG_nonneg : ∀ (a R z : ℝ) (hz : z ∈ Set.Icc (-R) R), 0 ≤ axialG a R z := by
    intro a R z hz
    unfold axialG
    rw [sub_nonneg, ← Real.sqrt_sq_eq_abs]
    apply Real.sqrt_le_sqrt
    nlinarith [hz.1, hz.2]
  have integral_axialG_le : ∀ (a R : ℝ) (ha : 0 ≤ a) (hR : 0 < R) (haR : a ≤ R), 3 * ∫ z in (-R)..R, axialG a R z = 3 * R ^ 2 - a ^ 2 := by
    intro a R ha hR haR
    unfold axialG
    rw [intervalIntegral.integral_sub (by apply Continuous.intervalIntegrable; fun_prop)
      (by apply Continuous.intervalIntegrable; fun_prop), integral_abs_sub a R ha hR, if_pos haR]
    rcases eq_or_lt_of_le ha with h0 | hpos
    · subst h0
      simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, add_zero, mul_zero,
        zero_mul, sub_zero, Real.sqrt_sq hR.le, intervalIntegral.integral_const, smul_eq_mul]
      ring
    · have h := integral_sqrt_lin a R hpos hR
      rw [abs_of_nonneg (by linarith : 0 ≤ R - a)] at h
      have : ∫ z in (-R)..R, √(R ^ 2 + a ^ 2 - 2 * a * z) = 2 * R ^ 2 + 2 * a ^ 2 / 3 := by
        apply mul_left_cancel₀ (by positivity : (3 * a) ≠ 0)
        rw [h]; ring
      rw [this]; ring
  have integral_axialG_gt : ∀ (a R : ℝ) (hR : 0 < R) (haR : R < a), 3 * a * ∫ z in (-R)..R, axialG a R z = 2 * R ^ 3 := by
    intro a R hR haR
    have ha : 0 < a := by linarith
    unfold axialG
    rw [intervalIntegral.integral_sub (by apply Continuous.intervalIntegrable; fun_prop)
      (by apply Continuous.intervalIntegrable; fun_prop), integral_abs_sub a R ha.le hR,
      if_neg (not_le.mpr haR), mul_sub, integral_sqrt_lin a R ha hR,
      abs_of_neg (by linarith : R - a < 0)]
    ring
  have axis_lintegral : ∀ (a R : ℝ) (hR : 0 < R), ∫⁻ p : ℝ × (ℝ × ℝ), Set.indicator {p : ℝ × (ℝ × ℝ) | p.1 ^ 2 + (p.2.1 ^ 2 + p.2.2 ^ 2) < R ^ 2} (fun p => ENNReal.ofReal (1 / √((p.1 - a) ^ 2 + (p.2.1 ^ 2 + p.2.2 ^ 2)))) p = ENNReal.ofReal (2 * π * ∫ z in (-R)..R, axialG a R z) := by
    intro a R hR
    rw [Measure.volume_eq_prod, lintegral_prod _ (by
      refine (Measurable.indicator ?_ ?_).aemeasurable
      · fun_prop
      · exact measurableSet_lt (by fun_prop) (by fun_prop))]
    have inner : ∀ z : ℝ, ∫⁻ q : ℝ × ℝ,
        Set.indicator {p : ℝ × (ℝ × ℝ) | p.1 ^ 2 + (p.2.1 ^ 2 + p.2.2 ^ 2) < R ^ 2}
          (fun p => ENNReal.ofReal (1 / √((p.1 - a) ^ 2 + (p.2.1 ^ 2 + p.2.2 ^ 2)))) (z, q) =
        Set.indicator (Ioo (-R) R) (fun z => ENNReal.ofReal (2 * π * axialG a R z)) z := by
      intro z
      by_cases hz : z ∈ Ioo (-R) R
      · rw [Set.indicator_of_mem hz]
        have hs2 : 0 ≤ R ^ 2 - z ^ 2 := by nlinarith [hz.1, hz.2]
        have h := disk_lintegral (z - a) (√(R ^ 2 - z ^ 2)) (Real.sqrt_nonneg _)
        rw [Real.sq_sqrt hs2] at h
        convert h using 2
        · ext q
          simp only [Set.indicator, mem_setOf_eq]
          congr 1
          exact propext ⟨fun h => by linarith, fun h => by linarith⟩
        · unfold axialG; congr 3; ring
      · rw [Set.indicator_of_notMem hz]
        have : ∀ q : ℝ × ℝ, ¬ (z ^ 2 + (q.1 ^ 2 + q.2 ^ 2) < R ^ 2) := by
          intro q h; apply hz; constructor <;> nlinarith [sq_nonneg q.1, sq_nonneg q.2]
        simp [Set.indicator, this]
    simp_rw [inner]
    rw [lintegral_indicator measurableSet_Ioo, ← ofReal_integral_eq_lintegral_ofReal]
    · rw [integral_const_mul, intervalIntegral.integral_of_le (by linarith),
        integral_Ioc_eq_integral_Ioo]
    · have hc : Continuous (fun z => axialG a R z) := by unfold axialG; fun_prop
      exact Integrable.const_mul ((hc.integrableOn_Icc (a := -R) (b := R)).mono_set
        Ioo_subset_Icc_self) _
    · refine (ae_restrict_iff' measurableSet_Ioo).mpr (Filter.Eventually.of_forall fun z hz => ?_)
      exact mul_nonneg (by positivity) (axialG_nonneg a R z ⟨hz.1.le, hz.2.le⟩)
  have toCoord_mp : MeasurePreserving toCoord := by
    exact (EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp _).trans ((volume_preserving_piFinSuccAbove
    (fun _ : Fin 3 => ℝ) 0).trans ((MeasurePreserving.id volume).prod
    (volume_preserving_finTwoArrow ℝ)))
  have toCoord_apply : ∀ (y : E3), toCoord y = (y 0, (y 1, y 2)) := by
    intro y
    exact rfl
  have norm_sq_E3 : ∀ (y : E3), ‖y‖ ^ 2 = y 0 ^ 2 + (y 1 ^ 2 + y 2 ^ 2) := by
    intro y
    rw [EuclideanSpace.norm_eq, Real.sq_sqrt (Finset.sum_nonneg fun i _ => by positivity),
      Fin.sum_univ_three]
    simp [Real.norm_eq_abs, sq_abs, add_assoc]
  have lintegral_ball_axis : ∀ (a R : ℝ) (hR : 0 < R), ∫⁻ y in Metric.ball (0 : E3) R, ENNReal.ofReal (1 / ‖y - a • e0‖) = ENNReal.ofReal (2 * π * ∫ z in (-R)..R, axialG a R z) := by
    intro a R hR
    rw [← axis_lintegral a R hR, ← lintegral_indicator Metric.isOpen_ball.measurableSet,
      ← toCoord_mp.lintegral_comp_emb toCoord.measurableEmbedding]
    congr 1; ext y
    simp only [Set.indicator, toCoord_apply, mem_setOf_eq, Metric.mem_ball, dist_zero_right]
    have hn : ‖y‖ < R ↔ y 0 ^ 2 + (y 1 ^ 2 + y 2 ^ 2) < R ^ 2 := by
      rw [← norm_sq_E3]; exact (pow_lt_pow_iff_left₀ (norm_nonneg _) hR.le (by norm_num)).symm
    have hd : ‖y - a • e0‖ = √((y 0 - a) ^ 2 + (y 1 ^ 2 + y 2 ^ 2)) := by
      rw [← Real.sqrt_sq (norm_nonneg _), norm_sq_E3]
      simp [e0, PiLp.single_apply]
    by_cases h : ‖y‖ < R
    · rw [if_pos h, if_pos (hn.mp h), hd]
    · rw [if_neg h, if_neg (fun h' => h (hn.mpr h'))]
  have two_pi_axialG : ∀ (a R : ℝ) (ha : 0 ≤ a) (hR : 0 < R), 2 * π * ∫ z in (-R)..R, axialG a R z = ballPotential R a := by
    intro a R ha hR
    unfold ballPotential
    split_ifs with h
    · have := integral_axialG_le a R ha hR h
      rw [show ∫ z in (-R)..R, axialG a R z = R ^ 2 - a ^ 2 / 3 by linarith]
    · have hlt : R < a := not_le.mp h
      have ha' : 0 < a := by linarith
      have := integral_axialG_gt a R hR hlt
      rw [show ∫ z in (-R)..R, axialG a R z = 2 * R ^ 3 / (3 * a) by
        field_simp; linarith]
      ring
  have lintegral_ball_inv_dist : ∀ (R : ℝ) (hR : 0 < R) (x : E3), ∫⁻ y in Metric.ball (0 : E3) R, ENNReal.ofReal (1 / ‖x - y‖) = ENNReal.ofReal (ballPotential R ‖x‖) := by
    intro R hR x
    have hx : ‖x‖ = ‖(‖x‖) • e0‖ := by simp [e0, norm_smul]
    set L : E3 ≃ₗᵢ[ℝ] E3 := (ℝ ∙ (x - ‖x‖ • e0))ᗮ.reflection with hL
    have hLx : L x = ‖x‖ • e0 := Submodule.reflection_sub hx
    rw [← two_pi_axialG ‖x‖ R (norm_nonneg _) hR, ← lintegral_ball_axis ‖x‖ R hR,
      ← lintegral_indicator Metric.isOpen_ball.measurableSet,
      ← lintegral_indicator Metric.isOpen_ball.measurableSet]
    conv_rhs => rw [← L.measurePreserving.lintegral_comp_emb L.toHomeomorph.measurableEmbedding]
    congr 1; ext y
    simp only [Set.indicator, Metric.mem_ball, dist_zero_right, LinearIsometryEquiv.norm_map]
    split_ifs
    · rw [← hLx, ← map_sub, LinearIsometryEquiv.norm_map, norm_sub_rev]
    · rfl
  have ballPotential_nonneg : ∀ (R r : ℝ) (hR : 0 < R) (hr : 0 ≤ r), 0 ≤ ballPotential R r := by
    intro R r hR hr
    unfold ballPotential
    split_ifs with h
    · have : r ^ 2 ≤ R ^ 2 := by nlinarith
      have := Real.pi_pos
      nlinarith
    · have := Real.pi_pos; positivity
  have hmeas : AEStronglyMeasurable (fun y : E3 => 1 / ‖x - y‖)
      (volume.restrict (Metric.ball (0 : E3) R)) :=
    (measurable_const.div (by fun_prop : Measurable fun y : E3 => ‖x - y‖)).aestronglyMeasurable
  have hnn : 0 ≤ᵐ[volume.restrict (Metric.ball (0 : E3) R)] fun y => 1 / ‖x - y‖ :=
    Filter.Eventually.of_forall fun y => by positivity
  have hl := lintegral_ball_inv_dist R hR x
  refine ⟨⟨hmeas, ?_⟩, ?_⟩
  · rw [hasFiniteIntegral_iff_ofReal hnn, hl]; exact ENNReal.ofReal_lt_top
  · rw [integral_eq_lintegral_of_nonneg_ae hnn hmeas, hl,
      ENNReal.toReal_ofReal (ballPotential_nonneg R _ hR (norm_nonneg _))]

end QOU.Nuclear.FccBallCoulombLimit.Newton
