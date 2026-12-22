import QOU.Transcendental.Observations.QCltEsseenSharp.IntegrableDlt

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `integral_Dlt_mul_exp`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Fourier
open QOU.Observations.QCltEsseenSmoothing
variable {ν : Measure ℝ}

theorem integral_Dlt_mul_exp [IsProbabilityMeasure ν] (hν : Integrable id ν) {s : ℝ}
    (hs : s ≠ 0) : ∫ z : ℝ, (Dlt ν z : ℂ) * cexp (s * z * I)
      = (charFun (gaussianReal 0 1) s - charFun ν s) / (s * I) := by
  have hi : ∀ (μ : Measure ℝ) [IsProbabilityMeasure μ], Integrable id μ →
      Integrable (fun z : ℝ => (D μ z : ℂ) * cexp (s * z * I)) := fun μ _ hμ => by
    refine (integrable_D hμ).norm.mono'
      ((Complex.measurable_ofReal.comp (measurable_D μ)).mul (by fun_prop)).aestronglyMeasurable
      (Filter.Eventually.of_forall fun z => ?_)
    have : cexp (s * z * I) = cexp ((s * z : ℝ) * I) := by push_cast; rfl
    rw [this, norm_mul, norm_exp_ofReal_mul_I, mul_one, norm_real]
  simp_rw [Dlt_eq, ofReal_sub, sub_mul]
  rw [integral_sub (hi ν hν) (hi _ integrable_id_gaussian), integral_D_mul_exp hν hs,
    integral_D_mul_exp integrable_id_gaussian hs]
  ring

end Fourier
end QOU.Observations.QCltEsseenSharp
