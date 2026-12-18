import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Measure.CharacteristicFunction.Basic
import Mathlib.MeasureTheory.Integral.Prod

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Fourier transform of a distribution function minus a step

For a probability law `μ` on `ℝ` with a first moment, `D μ z = μ(−∞, z] − 𝟙[0 ≤ z]` is
integrable (`integrable_D`), and for `s ≠ 0`

  `∫ D_μ(z) e^{isz} dz = (1 − φ_μ(s))/(is)`   (`integral_D_mul_exp`),

`φ_μ = charFun μ`. The proof writes `D_μ(z) = ∫ (𝟙[y ≤ z] − 𝟙[0 ≤ z]) dμ(y)` and applies
Fubini; the `z`-integral of `𝟙[y ≤ z] − 𝟙[0 ≤ z]` against `e^{isz}` is `−∫₀^y e^{isz} dz`. No
Stieltjes integration, no `sorry`, no axiom.
-/

namespace QOU.Observations.QCltEsseenSharpFourier

open MeasureTheory ProbabilityTheory Real Complex Set

/-- `𝟙[y ≤ z] − 𝟙[0 ≤ z]`. -/
noncomputable def ee (y z : ℝ) : ℝ := (Iic z).indicator 1 y - (Ici 0).indicator 1 z

/-- `D_μ(z) = μ(−∞, z] − 𝟙[0 ≤ z]`. -/
noncomputable def D (μ : Measure ℝ) (z : ℝ) : ℝ := μ.real (Iic z) - (Ici 0).indicator 1 z

theorem ee_of_nonneg {y : ℝ} (hy : 0 ≤ y) : ee y = -(Ico 0 y).indicator 1 := by
  funext z
  simp only [ee, indicator, mem_Iic, mem_Ici, mem_Ico, Pi.one_apply, Pi.neg_apply]
  by_cases h1 : y ≤ z
  · simp [h1, hy.trans h1, not_lt.2 h1]
  · by_cases h2 : 0 ≤ z
    · simp [h1, h2, not_le.1 h1]
    · simp [h1, h2]

theorem ee_of_neg {y : ℝ} (hy : y < 0) : ee y = (Ico y 0).indicator 1 := by
  funext z
  simp only [ee, indicator, mem_Iic, mem_Ici, mem_Ico, Pi.one_apply]
  by_cases h2 : 0 ≤ z
  · simp [h2, hy.le.trans h2, not_lt.2 h2]
  · by_cases h1 : y ≤ z
    · simp [h1, h2, not_le.1 h2]
    · simp [h1, h2]

theorem measurable_ee : Measurable (Function.uncurry ee) := by
  unfold ee Function.uncurry
  refine Measurable.sub ?_ ?_
  · exact (measurable_const.indicator (measurableSet_le measurable_fst measurable_snd))
  · exact (measurable_const.indicator measurableSet_Ici).comp measurable_snd

theorem integrable_ee (y : ℝ) : Integrable (ee y) := by
  rcases le_or_gt 0 y with hy | hy
  · rw [ee_of_nonneg hy]
    exact ((integrable_indicator_iff measurableSet_Ico).2 (integrableOn_const
      (by simp))).neg
  · rw [ee_of_neg hy]
    exact (integrable_indicator_iff measurableSet_Ico).2 (integrableOn_const (by simp))

theorem integral_abs_ee (y : ℝ) : ∫ z, |ee y z| = |y| := by
  rcases le_or_gt 0 y with hy | hy
  · rw [ee_of_nonneg hy]
    simp only [Pi.neg_apply, abs_neg]
    rw [show (fun z => |(Ico 0 y).indicator (1 : ℝ → ℝ) z|) = (Ico 0 y).indicator 1 from
      funext fun z => by simp [indicator]; split_ifs <;> simp]
    rw [integral_indicator_one measurableSet_Ico, Real.volume_real_Ico_of_le hy, sub_zero,
      abs_of_nonneg hy]
  · rw [ee_of_neg hy]
    rw [show (fun z => |(Ico y 0).indicator (1 : ℝ → ℝ) z|) = (Ico y 0).indicator 1 from
      funext fun z => by simp [indicator]; split_ifs <;> simp]
    rw [integral_indicator_one measurableSet_Ico, Real.volume_real_Ico_of_le hy.le,
      abs_of_neg hy]
    ring

theorem integral_ee_mul_exp (y : ℝ) {s : ℝ} (hs : s ≠ 0) :
    ∫ z : ℝ, (ee y z : ℂ) * cexp (s * z * I) = -(cexp (s * y * I) - 1) / (s * I) := by
  have hc : (s : ℂ) * I ≠ 0 := mul_ne_zero (by exact_mod_cast hs) I_ne_zero
  have hint : ∫ z in (0 : ℝ)..y, cexp (s * z * I) = (cexp (s * y * I) - 1) / (s * I) := by
    have := integral_exp_mul_complex (a := 0) (b := y) hc
    simp only [ofReal_zero, mul_zero, Complex.exp_zero] at this
    have e : ∀ z : ℝ, cexp (s * z * I) = cexp (s * I * z) := fun z => by ring_nf
    simp_rw [e]; exact this
  rw [neg_div, ← hint]
  rcases le_or_gt 0 y with hy | hy
  · rw [ee_of_nonneg hy, intervalIntegral.integral_of_le hy, integral_Ioc_eq_integral_Ioo,
      ← integral_Ico_eq_integral_Ioo,
      ← integral_neg, ← integral_indicator measurableSet_Ico]
    congr 1; funext z
    simp only [Pi.neg_apply, indicator]
    split_ifs <;> simp
  · rw [ee_of_neg hy, intervalIntegral.integral_symm, intervalIntegral.integral_of_le hy.le,
      integral_Ioc_eq_integral_Ioo, ← integral_Ico_eq_integral_Ioo, neg_neg,
      ← integral_indicator measurableSet_Ico]
    congr 1; funext z
    simp only [indicator]
    split_ifs <;> simp

variable {μ : Measure ℝ}

theorem integrable_ee_prod_re (hμ : Integrable id μ) :
    Integrable (fun p : ℝ × ℝ => ee p.1 p.2) (μ.prod volume) := by
  refine (integrable_prod_iff (measurable_ee.aestronglyMeasurable :
    AEStronglyMeasurable (fun p : ℝ × ℝ => ee p.1 p.2) _)).2
    ⟨Filter.Eventually.of_forall fun y => integrable_ee y, ?_⟩
  refine hμ.norm.congr (Filter.Eventually.of_forall fun y => ?_)
  simp only [Real.norm_eq_abs, id, Function.uncurry_apply_pair, integral_abs_ee]

theorem integrable_ee_prod (hμ : Integrable id μ) (s : ℝ) :
    Integrable (fun p : ℝ × ℝ => (ee p.1 p.2 : ℂ) * cexp (s * p.2 * I)) (μ.prod volume) := by
  have hm : AEStronglyMeasurable (fun p : ℝ × ℝ => (ee p.1 p.2 : ℂ) * cexp (s * p.2 * I))
      (μ.prod volume) := by
    refine (Measurable.mul ?_ (by fun_prop)).aestronglyMeasurable
    exact Complex.measurable_ofReal.comp measurable_ee
  refine (integrable_ee_prod_re hμ).norm.mono' hm (Filter.Eventually.of_forall fun p => ?_)
  have : cexp (s * p.2 * I) = cexp ((s * p.2 : ℝ) * I) := by push_cast; rfl
  rw [this, norm_mul, norm_exp_ofReal_mul_I, mul_one, norm_real]

theorem D_eq_integral [IsProbabilityMeasure μ] (z : ℝ) : D μ z = ∫ y, ee y z ∂μ := by
  simp only [ee]
  have h1 : Integrable (fun y => (Iic z).indicator (1 : ℝ → ℝ) y) μ :=
    (integrable_const (1 : ℝ)).indicator measurableSet_Iic
  rw [integral_sub h1 (integrable_const _),
    integral_indicator_one measurableSet_Iic, integral_const, D]
  simp

/-- `D_μ` is integrable when `μ` has a first moment. -/
theorem integrable_D [IsProbabilityMeasure μ] (hμ : Integrable id μ) : Integrable (D μ) :=
  (integrable_ee_prod_re hμ).integral_prod_right.congr
    (Filter.Eventually.of_forall fun z => (D_eq_integral z).symm)

/-- **The Fourier transform of `μ(−∞, z] − 𝟙[0 ≤ z]`**: `(1 − φ_μ(s))/(is)`, `s ≠ 0`. -/
theorem integral_D_mul_exp [IsProbabilityMeasure μ] (hμ : Integrable id μ) {s : ℝ}
    (hs : s ≠ 0) :
    ∫ z : ℝ, (D μ z : ℂ) * cexp (s * z * I) = (1 - charFun μ s) / (s * I) := by
  have e1 : ∀ z : ℝ, (D μ z : ℂ) * cexp (s * z * I)
      = ∫ y, (ee y z : ℂ) * cexp (s * z * I) ∂μ := fun z => by
    rw [D_eq_integral, integral_mul_const]
    congr 1; exact integral_ofReal.symm
  simp_rw [e1]
  rw [← integral_integral_swap (f := fun y z => (ee y z : ℂ) * cexp (s * z * I))
    (integrable_ee_prod hμ s)]
  simp_rw [integral_ee_mul_exp _ hs]
  have hi : Integrable (fun y : ℝ => cexp (s * y * I)) μ := by
    refine (integrable_const (1 : ℝ)).mono' (by fun_prop)
      (Filter.Eventually.of_forall fun y => ?_)
    have : cexp (s * y * I) = cexp ((s * y : ℝ) * I) := by push_cast; rfl
    rw [this, norm_exp_ofReal_mul_I]
  rw [integral_div, integral_neg, integral_sub hi (integrable_const _), integral_const,
    ← charFun_apply_real]
  simp only [probReal_univ, one_smul]
  ring

end QOU.Observations.QCltEsseenSharpFourier
