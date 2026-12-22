import QOU.Transcendental.Observations.QCltEsseenSharp

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `integrable_mul_kern`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Unsmooth

theorem integrable_mul_kern (hT : 0 < T) {G : ℝ → ℝ} (hG : Measurable G) {M : ℝ}
    (hM : ∀ z, |G z| ≤ M) (c : ℝ) (σ : ℝ) :
    Integrable (fun y => G (c + σ * y) * kern T y) := by
  refine ((integrable_kern hT).const_mul M).mono'
    ((hG.comp (by fun_prop)).mul measurable_kern).aestronglyMeasurable
    (Filter.Eventually.of_forall fun y => ?_)
  rw [norm_mul, Real.norm_eq_abs, Real.norm_of_nonneg (kern_nonneg hT y)]
  exact mul_le_mul_of_nonneg_right (hM _) (kern_nonneg hT y)

end Unsmooth
end QOU.Observations.QCltEsseenSharp
