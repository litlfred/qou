import QOU.Transcendental.Observations.QCltEsseenSharp.DltEq

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `measurable_Dlt`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Fourier
open QOU.Observations.QCltEsseenSmoothing
variable {ν : Measure ℝ}

theorem measurable_Dlt [IsFiniteMeasure ν] : Measurable (Dlt ν) :=
  (measurable_cdf ν).sub (measurable_cdf _)

end Fourier
end QOU.Observations.QCltEsseenSharp
