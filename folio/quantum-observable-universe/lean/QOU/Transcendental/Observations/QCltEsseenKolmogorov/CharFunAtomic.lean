import QOU.Transcendental.Observations.QCltEsseenCharFun
import QOU.Transcendental.Observations.QCltEsseenCharFun.NormCharFunSubLe
import QOU.Transcendental.Observations.QCltEsseenSmoothing
import QOU.Transcendental.Observations.QCltEsseenSmoothing.AbsFdSubPhiLeOfCharFun
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LevelOneLawIffJones

/-!
# `QCltEsseenKolmogorov`, step 1 of 8: `charFun_atomic`

Split from `QOU.Transcendental.Observations.QCltEsseenKolmogorov` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 charFun_atomic
-/

namespace QOU.Observations.QCltEsseenKolmogorov

open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltEsseenCharFun QOU.Observations.QCltEsseenSmoothing

variable {Λ : Finset ℝ} {w : ℝ → ℝ}

/-- The characteristic function of `Σ_λ w_λ δ_λ`. -/
theorem charFun_atomic (hw : ∀ l ∈ Λ, 0 ≤ w l) (s : ℝ) :
    charFun (atomic Λ w) s = ∑ l ∈ Λ, (w l : ℂ) * cexp ((l * s : ℝ) * I) := by
  rw [charFun_apply, atomic, integral_finset_sum_measure fun l _ =>
    (integrable_dirac (by simp)).smul_measure ENNReal.ofReal_ne_top]
  refine Finset.sum_congr rfl fun l hl => ?_
  rw [integral_smul_measure, integral_dirac, ENNReal.toReal_ofReal (hw l hl)]
  simp [Complex.real_smul, mul_comm]
end QOU.Observations.QCltEsseenKolmogorov
