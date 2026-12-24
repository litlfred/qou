import QOU.Transcendental.Observations.QCltEsseenSharpFourier.IntegrableEeProd
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Measure.CharacteristicFunction
import Mathlib.MeasureTheory.Integral.Prod

/-!
# `QCltEsseenSharpFourier`, step 5 of 5: `integral_D_mul_exp`

Split from `QOU.Transcendental.Observations.QCltEsseenSharpFourier` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_D_mul_exp
-/

namespace QOU.Observations.QCltEsseenSharpFourier
open MeasureTheory ProbabilityTheory Real Complex Set
variable {μ : Measure ℝ}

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
  simp only [measureReal_univ_eq_one, one_smul]
  ring

end QOU.Observations.QCltEsseenSharpFourier
