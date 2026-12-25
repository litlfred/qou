import QOU.Transcendental.Nuclear.NewtonBallPotential
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.MeasureTheory.Integral.Gamma
import Mathlib.MeasureTheory.Function.L1Space.Integrable

/-!
# Newton's shell theorem

* `map_norm_newton`: the image under `y ↦ ‖y‖` of the measure `dy / ‖x - y‖` on `ℝ³` is
  `4π r² dr / max(r, ‖x‖)` on `(0, ∞)`. So the average of `1 / ‖x - y‖` over the sphere `‖y‖ = r`
  is `1 / max(r, ‖x‖)`: a spherical shell acts outside like its charge at the centre, and its
  potential is constant inside.
* `lintegral_radial_newton`, `integral_radial_newton`: the potential of an arbitrary radial density.

The proof compares the two measures on the intervals `[0, R)`, where the first is the potential of
the uniform ball (`newton_ball`). No measured value appears.

Archimedean step: T3 map_norm_newton

Ref: [newton1687] Principia, Book I, Propositions 70 and 71.
-/

open MeasureTheory Set Real
open scoped ENNReal

namespace QOU.Nuclear.FccBallCoulombLimit.Newton

/-- The radial weight `4π r² / max(r, a)`. -/
noncomputable def shellWeight (a r : ℝ) : ℝ := 4 * π * r ^ 2 / max r a

theorem shellWeight_nonneg {a r : ℝ} (hr : 0 < r) : 0 ≤ shellWeight a r := by
  unfold shellWeight
  have : 0 < max r a := lt_max_of_lt_left hr
  positivity

theorem measurable_shellWeight (a : ℝ) : Measurable (shellWeight a) := by
  unfold shellWeight; fun_prop

theorem measurable_newton (x : E3) : Measurable fun y : E3 => 1 / ‖x - y‖ := by fun_prop

private theorem integral_shellWeight {a : ℝ} (ha : 0 ≤ a) {R : ℝ} (hR : 0 < R) :
    IntegrableOn (shellWeight a) (Ioo 0 R) ∧
      ∫ r in Ioo 0 R, shellWeight a r = ballPotential R a := by
  have inner : ∀ s : ℝ, 0 < s → s ≤ a → IntegrableOn (shellWeight a) (Ioc 0 s) ∧
      ∫ r in Ioc 0 s, shellWeight a r = 4 * π * s ^ 3 / (3 * a) := by
    intro s hs hsa
    have ha' : 0 < a := hs.trans_le hsa
    have e : EqOn (fun r => 4 * π / a * r ^ 2) (shellWeight a) (Ioc 0 s) := fun r hr => by
      simp only [shellWeight, max_eq_right (hr.2.trans hsa)]; ring
    have hi : IntegrableOn (fun r : ℝ => 4 * π / a * r ^ 2) (Ioc 0 s) :=
      (Continuous.integrableOn_Icc (by fun_prop)).mono_set Ioc_subset_Icc_self
    refine ⟨hi.congr_fun e measurableSet_Ioc, ?_⟩
    rw [← setIntegral_congr_fun measurableSet_Ioc e, ← intervalIntegral.integral_of_le hs.le,
      intervalIntegral.integral_const_mul, integral_pow]
    field_simp; ring
  have outer : ∀ b s : ℝ, 0 ≤ b → a ≤ b → b ≤ s → IntegrableOn (shellWeight a) (Ioc b s) ∧
      ∫ r in Ioc b s, shellWeight a r = 2 * π * (s ^ 2 - b ^ 2) := by
    intro b s hb hab hbs
    have e : EqOn (fun r => 4 * π * r) (shellWeight a) (Ioc b s) := fun r hr => by
      have hr0 : 0 < r := hb.trans_lt hr.1
      simp only [shellWeight, max_eq_left (hab.trans hr.1.le)]; field_simp
    have hi : IntegrableOn (fun r : ℝ => 4 * π * r) (Ioc b s) :=
      (Continuous.integrableOn_Icc (by fun_prop)).mono_set Ioc_subset_Icc_self
    refine ⟨hi.congr_fun e measurableSet_Ioc, ?_⟩
    rw [← setIntegral_congr_fun measurableSet_Ioc e, ← intervalIntegral.integral_of_le hbs,
      intervalIntegral.integral_const_mul, integral_id]
    ring
  rw [← integral_Ioc_eq_integral_Ioo, ← integrableOn_Ioc_iff_integrableOn_Ioo]
  unfold ballPotential
  split_ifs with h
  · rcases ha.eq_or_lt with rfl | ha'
    · obtain ⟨h1, h2⟩ := outer 0 R le_rfl le_rfl hR.le
      exact ⟨h1, by rw [h2]; ring⟩
    · obtain ⟨h1, h2⟩ := inner a ha' le_rfl
      obtain ⟨h3, h4⟩ := outer a R ha le_rfl h
      rw [← Ioc_union_Ioc_eq_Ioc ha h]
      refine ⟨h1.union h3, ?_⟩
      rw [setIntegral_union (Ioc_disjoint_Ioc_of_le le_rfl) measurableSet_Ioc h1 h3, h2, h4]
      field_simp; ring
  · exact inner R hR (not_le.1 h).le

private theorem mapNorm_Iio (x : E3) (R : ℝ) :
    ((volume.withDensity fun y : E3 => ENNReal.ofReal (1 / ‖x - y‖)).map norm) (Iio R) =
      ENNReal.ofReal (if 0 < R then ballPotential R ‖x‖ else 0) := by
  rw [Measure.map_apply measurable_norm measurableSet_Iio,
    withDensity_apply _ (measurable_norm measurableSet_Iio)]
  have e : (norm ⁻¹' Iio R : Set E3) = Metric.ball 0 R := by ext y; simp
  rw [e]
  split_ifs with hR
  · obtain ⟨h1, h2⟩ := newton_ball R hR x
    rw [← h2, ofReal_integral_eq_lintegral_ofReal h1 (.of_forall fun y => by positivity)]
  · rw [Metric.ball_eq_empty.2 (not_lt.1 hR)]; simp

private theorem radial_Iio (x : E3) (R : ℝ) :
    ((volume.restrict (Ioi 0)).withDensity fun r => ENNReal.ofReal (shellWeight ‖x‖ r)) (Iio R) =
      ENNReal.ofReal (if 0 < R then ballPotential R ‖x‖ else 0) := by
  rw [withDensity_apply _ measurableSet_Iio, Measure.restrict_restrict measurableSet_Iio,
    Iio_inter_Ioi]
  split_ifs with hR
  · obtain ⟨h1, h2⟩ := integral_shellWeight (norm_nonneg x) hR
    rw [← h2, ofReal_integral_eq_lintegral_ofReal h1]
    exact (ae_restrict_iff' measurableSet_Ioo).2 (.of_forall fun r hr => shellWeight_nonneg hr.1)
  · rw [Ioo_eq_empty (by exact hR)]; simp

/-- **Newton's shell theorem.** The image of `dy / ‖x - y‖` under the norm is
`4π r² / max(r, ‖x‖) dr` on `(0, ∞)`. -/
theorem map_norm_newton (x : E3) :
    (volume.withDensity fun y : E3 => ENNReal.ofReal (1 / ‖x - y‖)).map norm =
      (volume.restrict (Ioi 0)).withDensity fun r => ENNReal.ofReal (shellWeight ‖x‖ r) := by
  refine Measure.ext_of_Ico' _ _ (fun a b _ => ?_) fun a b hab => ?_
  · refine ((measure_mono Ico_subset_Iio_self).trans_lt ?_).ne
    rw [mapNorm_Iio]; exact ENNReal.ofReal_lt_top
  · rw [← Iio_sdiff_Iio, measure_diff (Iio_subset_Iio hab.le) measurableSet_Iio.nullMeasurableSet,
      measure_diff (Iio_subset_Iio hab.le) measurableSet_Iio.nullMeasurableSet]
    · simp only [mapNorm_Iio, radial_Iio]
    · rw [radial_Iio]; exact ENNReal.ofReal_ne_top
    · rw [mapNorm_Iio]; exact ENNReal.ofReal_ne_top

/-- The potential of a radial density `f`, with values in `[0, ∞]`. -/
theorem lintegral_radial_newton (x : E3) {f : ℝ → ℝ≥0∞} (hf : Measurable f) :
    ∫⁻ y : E3, f ‖y‖ * ENNReal.ofReal (1 / ‖x - y‖) =
      ∫⁻ r in Ioi 0, f r * ENNReal.ofReal (shellWeight ‖x‖ r) := by
  have h := congrArg (fun μ => ∫⁻ r, f r ∂μ) (map_norm_newton x)
  try simp only at h
  rw [lintegral_map hf measurable_norm, lintegral_withDensity_eq_lintegral_mul _
    (measurable_newton x).ennreal_ofReal (g := fun y => f ‖y‖) (hf.comp measurable_norm),
    lintegral_withDensity_eq_lintegral_mul _ (measurable_shellWeight _).ennreal_ofReal hf] at h
  simpa only [Pi.mul_apply, mul_comm] using h

/-- The potential of a radial density `f` is the integral of `f(r) · 4π r² / max(r, ‖x‖)`. -/
theorem integral_radial_newton (x : E3) {f : ℝ → ℝ} (hf : Measurable f) :
    ∫ y : E3, f ‖y‖ * (1 / ‖x - y‖) = ∫ r in Ioi 0, f r * shellWeight ‖x‖ r := by
  have h := congrArg (fun μ => ∫ r, f r ∂μ) (map_norm_newton x)
  try simp only at h
  rw [integral_map measurable_norm.aemeasurable hf.aestronglyMeasurable,
    integral_withDensity_eq_integral_toReal_smul (measurable_newton x).ennreal_ofReal
      (.of_forall fun _ => ENNReal.ofReal_lt_top),
    integral_withDensity_eq_integral_toReal_smul (measurable_shellWeight _).ennreal_ofReal
      (.of_forall fun _ => ENNReal.ofReal_lt_top)] at h
  rw [show (fun y : E3 => f ‖y‖ * (1 / ‖x - y‖)) =
    fun y => (ENNReal.ofReal (1 / ‖x - y‖)).toReal • f ‖y‖ from funext fun y => by
      rw [ENNReal.toReal_ofReal (by positivity), smul_eq_mul, mul_comm], h]
  refine setIntegral_congr_fun measurableSet_Ioi fun r hr => ?_
  simp only [ENNReal.toReal_ofReal (shellWeight_nonneg hr), smul_eq_mul, mul_comm]

/-- The potential integral of a radial density converges when the radial integral does. -/
theorem integrable_radial_newton (x : E3) {f : ℝ → ℝ} (hf : Measurable f) :
    Integrable (fun y : E3 => f ‖y‖ * (1 / ‖x - y‖)) ↔
      IntegrableOn (fun r => f r * shellWeight ‖x‖ r) (Ioi 0) := by
  have key := lintegral_radial_newton x (f := fun r => ENNReal.ofReal |f r|)
    (by fun_prop)
  have e1 : ∫⁻ y : E3, ‖f ‖y‖ * (1 / ‖x - y‖)‖ₑ =
      ∫⁻ y : E3, ENNReal.ofReal |f ‖y‖| * ENNReal.ofReal (1 / ‖x - y‖) :=
    lintegral_congr fun y => by
      rw [Real.enorm_eq_ofReal_abs, abs_mul, abs_of_nonneg (show 0 ≤ 1 / ‖x - y‖ by positivity),
        ENNReal.ofReal_mul (abs_nonneg _)]
  have e2 : ∫⁻ r in Ioi 0, ‖f r * shellWeight ‖x‖ r‖ₑ =
      ∫⁻ r in Ioi 0, ENNReal.ofReal |f r| * ENNReal.ofReal (shellWeight ‖x‖ r) :=
    setLIntegral_congr_fun measurableSet_Ioi fun r hr => by
      simp only [Real.enorm_eq_ofReal_abs, abs_mul, abs_of_nonneg (shellWeight_nonneg hr),
        ENNReal.ofReal_mul (abs_nonneg _)]
  have m1 : AEStronglyMeasurable (fun y : E3 => f ‖y‖ * (1 / ‖x - y‖)) :=
    ((hf.comp measurable_norm).mul (measurable_newton x)).aestronglyMeasurable
  have m2 : AEStronglyMeasurable (fun r => f r * shellWeight ‖x‖ r) (volume.restrict (Ioi 0)) :=
    (hf.mul (measurable_shellWeight _)).aestronglyMeasurable
  simp only [IntegrableOn, Integrable, m1, m2, true_and, HasFiniteIntegral, e1, e2, key]

end QOU.Nuclear.FccBallCoulombLimit.Newton
