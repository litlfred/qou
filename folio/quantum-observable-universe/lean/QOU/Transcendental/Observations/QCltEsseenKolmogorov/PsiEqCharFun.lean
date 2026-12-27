import QOU.Transcendental.Observations.QCltEsseenKolmogorov.CharFunAtomic
import QOU.Transcendental.Observations.QCltEsseenCharFun
import QOU.Transcendental.Observations.QCltEsseenCharFun.NormCharFunSubLe
import QOU.Transcendental.Observations.QCltEsseenSmoothing
import QOU.Transcendental.Observations.QCltEsseenSmoothing.AbsFdSubPhiLeOfCharFun
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LevelOneLawIffJones

/-!
# `QCltEsseenKolmogorov`, step 2 of 8: `psi_eq_charFun`

Split from `QOU.Transcendental.Observations.QCltEsseenKolmogorov` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 psi_eq_charFun
-/

namespace QOU.Observations.QCltEsseenKolmogorov
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltEsseenCharFun QOU.Observations.QCltEsseenSmoothing
variable {Λ : Finset ℝ} {w : ℝ → ℝ}

theorem psi_eq_charFun (hw : ∀ l ∈ Λ, 0 ≤ w l) (σ t : ℝ) :
    psi Λ w σ t = charFun (atomic Λ w) (t / σ) := by
  rw [charFun_atomic hw, psi]
  refine Finset.sum_congr rfl fun l _ => ?_
  congr 4; ring
end QOU.Observations.QCltEsseenKolmogorov
