import QOU.Transcendental.Observations.QCltEsseenSharp.Esseen

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `integrable_id_of_exp`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Esseen
open QOU.Observations.QCltEsseenSmoothing QOU.Observations.QCltEsseenCharFun
open QOU.Observations.QCltBerryEsseenCited
variable {ν : Measure ℝ}

theorem integrable_id_of_exp {μ : Measure ℝ}
    (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) : Integrable id μ := by
  refine ((hexp 1).add (hexp (-1))).mono' measurable_id.aestronglyMeasurable
    (Filter.Eventually.of_forall fun x => ?_)
  rw [Real.norm_eq_abs, id]
  have h1 := Real.add_one_le_exp x
  have h2 := Real.add_one_le_exp (-x)
  simp only [one_mul, neg_mul, Pi.add_apply]
  rcases le_or_gt 0 x with hx | hx
  · rw [abs_of_nonneg hx]; linarith [Real.exp_pos (-x)]
  · rw [abs_of_neg hx]; linarith [Real.exp_pos x]

end Esseen
end QOU.Observations.QCltEsseenSharp
