import QOU.Transcendental.Observations.QCltEsseenSharpFourier.IntegralEeMulExp
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Measure.CharacteristicFunction.Basic
import Mathlib.MeasureTheory.Integral.Prod

/-!
# `QCltEsseenSharpFourier`, step 4 of 5: `integrable_ee_prod`

Split from `QOU.Transcendental.Observations.QCltEsseenSharpFourier` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integrable_ee_prod
-/

namespace QOU.Observations.QCltEsseenSharpFourier
open MeasureTheory ProbabilityTheory Real Complex Set
variable {μ : Measure ℝ}

theorem integrable_ee_prod (hμ : Integrable id μ) (s : ℝ) :
    Integrable (fun p : ℝ × ℝ => (ee p.1 p.2 : ℂ) * cexp (s * p.2 * I)) (μ.prod volume) := by
  have hm : AEStronglyMeasurable (fun p : ℝ × ℝ => (ee p.1 p.2 : ℂ) * cexp (s * p.2 * I))
      (μ.prod volume) := by
    refine (Measurable.mul ?_ (by fun_prop)).aestronglyMeasurable
    exact Complex.measurable_ofReal.comp measurable_ee
  refine (integrable_ee_prod_re hμ).norm.mono' hm (Filter.Eventually.of_forall fun p => ?_)
  have : cexp (s * p.2 * I) = cexp ((s * p.2 : ℝ) * I) := by push_cast; rfl
  rw [this, norm_mul, norm_exp_ofReal_mul_I, mul_one, norm_real]
end QOU.Observations.QCltEsseenSharpFourier
