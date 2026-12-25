import QOU.Transcendental.Observations.QCltEsseenSharp.AbsLeOfSmooth

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `Dlt_eq`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Fourier
open QOU.Observations.QCltEsseenSmoothing
variable {ν : Measure ℝ}

theorem Dlt_eq (ν : Measure ℝ) : Dlt ν = fun z => D ν z - D (gaussianReal 0 1) z := by
  funext z; simp only [Dlt, D]; ring

end Fourier
end QOU.Observations.QCltEsseenSharp
