import QOU.Transcendental.Observations.QCltEsseenSharp.MeasurableDlt

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `integrable_id_gaussian`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Fourier
open QOU.Observations.QCltEsseenSmoothing
variable {ν : Measure ℝ}

theorem integrable_id_gaussian : Integrable id (gaussianReal 0 1) :=
  memLp_one_iff_integrable.1 (by exact_mod_cast memLp_id_gaussianReal (μ := 0) (v := 1) 1)

end Fourier
end QOU.Observations.QCltEsseenSharp
