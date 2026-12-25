import QOU.Transcendental.Observations.QCltEsseenKolmogorov.AtomicRealIic
import QOU.Transcendental.Observations.QCltEsseenCharFun
import QOU.Transcendental.Observations.QCltEsseenCharFun.NormCharFunSubLe
import QOU.Transcendental.Observations.QCltEsseenSmoothing
import QOU.Transcendental.Observations.QCltEsseenSmoothing.AbsFdSubPhiLeOfCharFun
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LevelOneLawIffJones

/-!
# `QCltEsseenKolmogorov`, step 4 of 8: `isProbabilityMeasure_atomic`

Split from `QOU.Transcendental.Observations.QCltEsseenKolmogorov` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 isProbabilityMeasure_atomic
-/

namespace QOU.Observations.QCltEsseenKolmogorov
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltEsseenCharFun QOU.Observations.QCltEsseenSmoothing
variable {Λ : Finset ℝ} {w : ℝ → ℝ}

theorem isProbabilityMeasure_atomic (hw : ∀ l ∈ Λ, 0 ≤ w l) (h1 : ∑ l ∈ Λ, w l = 1) :
    IsProbabilityMeasure (atomic Λ w) :=
  ⟨by rw [atomic_univ Λ w hw, h1, ENNReal.ofReal_one]⟩
end QOU.Observations.QCltEsseenKolmogorov
