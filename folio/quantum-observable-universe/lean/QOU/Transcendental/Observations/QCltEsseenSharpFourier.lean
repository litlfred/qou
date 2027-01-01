import QOU.Transcendental.Observations.QCltEsseenSharpFourier.DEqIntegral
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

This file is split into a chain under `QCltEsseenSharpFourier/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_abs_ee
-/

namespace QOU.Observations.QCltEsseenSharpFourier
open MeasureTheory ProbabilityTheory Real Complex Set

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

variable {μ : Measure ℝ}

theorem integrable_ee_prod_re (hμ : Integrable id μ) :
    Integrable (fun p : ℝ × ℝ => ee p.1 p.2) (μ.prod volume) := by
  refine (integrable_prod_iff (measurable_ee.aestronglyMeasurable :
    AEStronglyMeasurable (fun p : ℝ × ℝ => ee p.1 p.2) _)).2
    ⟨Filter.Eventually.of_forall fun y => integrable_ee y, ?_⟩
  refine hμ.norm.congr (Filter.Eventually.of_forall fun y => ?_)
  simp only [Real.norm_eq_abs, id, Function.uncurry_apply_pair, integral_abs_ee]

/-- `D_μ` is integrable when `μ` has a first moment. -/
theorem integrable_D [IsProbabilityMeasure μ] (hμ : Integrable id μ) : Integrable (D μ) :=
  (integrable_ee_prod_re hμ).integral_prod_right.congr
    (Filter.Eventually.of_forall fun z => (D_eq_integral z).symm)
end QOU.Observations.QCltEsseenSharpFourier
