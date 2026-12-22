import QOU.Transcendental.Observations.QCltEsseenSharp.IntegrableIdGaussian

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `integrable_Dlt`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Fourier
open QOU.Observations.QCltEsseenSmoothing
variable {ν : Measure ℝ}

theorem integrable_Dlt [IsProbabilityMeasure ν] (hν : Integrable id ν) : Integrable (Dlt ν) := by
  rw [Dlt_eq]; exact (integrable_D hν).sub (integrable_D integrable_id_gaussian)

end Fourier
end QOU.Observations.QCltEsseenSharp
