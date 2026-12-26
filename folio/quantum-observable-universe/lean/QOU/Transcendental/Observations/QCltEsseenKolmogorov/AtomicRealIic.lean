import QOU.Transcendental.Observations.QCltEsseenKolmogorov.PsiEqCharFun
import QOU.Transcendental.Observations.QCltEsseenCharFun
import QOU.Transcendental.Observations.QCltEsseenCharFun.NormCharFunSubLe
import QOU.Transcendental.Observations.QCltEsseenSmoothing
import QOU.Transcendental.Observations.QCltEsseenSmoothing.AbsFdSubPhiLeOfCharFun
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LevelOneLawIffJones

/-!
# `QCltEsseenKolmogorov`, step 3 of 8: `atomic_real_Iic`

Split from `QOU.Transcendental.Observations.QCltEsseenKolmogorov` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 atomic_real_Iic
-/

namespace QOU.Observations.QCltEsseenKolmogorov
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltEsseenCharFun QOU.Observations.QCltEsseenSmoothing
variable {Λ : Finset ℝ} {w : ℝ → ℝ}

theorem atomic_real_Iic (hw : ∀ l ∈ Λ, 0 ≤ w l) {σ : ℝ} (hσ : 0 < σ) (a : ℝ) :
    (atomic Λ w).real (Iic (a * σ)) = Fd Λ w σ a := by
  rw [← integral_indicator_one measurableSet_Iic, integral_atomic Λ w hw, Fd]
  refine Finset.sum_congr rfl fun l _ => ?_
  congr 1
  simp only [indicator, mem_Iic, Pi.one_apply, div_le_iff₀ hσ]
end QOU.Observations.QCltEsseenKolmogorov
