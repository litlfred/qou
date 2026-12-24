import QOU.Transcendental.Observations.QCltEsseenSharp.FmnSharp

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `kolmogorov_atomic_sharp`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Esseen
open QOU.Observations.QCltEsseenSmoothing QOU.Observations.QCltEsseenCharFun
open QOU.Observations.QCltBerryEsseenCited
variable {ν : Measure ℝ}

/-- **The sharp rate for finitely supported laws** (replaces
`QCltEsseenKolmogorov.kolmogorov_atomic`, `59·C₀^{1/3}` ↦ `15·C₀`). -/
theorem kolmogorov_atomic_sharp {Λ : Finset ℝ} {w : ℝ → ℝ} (hw : ∀ l ∈ Λ, 0 ≤ w l)
    (h1 : ∑ l ∈ Λ, w l = 1) {N D A : ℝ} (hN : 0 < N) (hD : 0 < D) (hA : 0 < A)
    (hcent : ∫ x, x ∂(QCltMarkovSpectralMeasure.atomic Λ w) = 0)
    (hvar : 0 < variance id (QCltMarkovSpectralMeasure.atomic Λ w))
    (hcum : UniformCumulantBound (QCltMarkovSpectralMeasure.atomic Λ w) N D A) (a : ℝ) :
    |(QCltMarkovSpectralMeasure.atomic Λ w).real
        (Iic (a * √(variance id (QCltMarkovSpectralMeasure.atomic Λ w))))
        - (gaussianReal 0 1).real (Iic a)|
      ≤ 15 * C0 (QCltMarkovSpectralMeasure.atomic Λ w) N D A := by
  haveI := QCltEsseenKolmogorov.isProbabilityMeasure_atomic hw h1
  exact kolmogorov_sharp (fun t => QCltMarkovSpectralMeasure.integrable_atomic Λ w _) hcent
    hvar hN hD hA hcum a

end Esseen
end QOU.Observations.QCltEsseenSharp
