import QOU.Transcendental.Observations.QCltMarkovJonesRoot.SkSelf
import QOU.Transcendental.Observations.QCltMarkovJonesRoot.KolmogorovGraph
import QOU.Observations.QCltMarkovJonesRootPath
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe

/-!
# `QCltMarkovJonesRoot`, step 6 of 15: `sk_pos`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesRoot` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sk_pos
-/


namespace QOU.Observations.QCltMarkovJonesRoot

open Polynomial Finset
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovShift
open QOU.Observations.QCltMarkovSpectralMeasure QOU.Observations.QCltMarkovJonesSymmetric
open QOU.Observations.QCltMarkovJonesRootPath QOU.Observations.QCltMarkovCumulantsGeneral

section Root

open Real


theorem sk_pos {k j : ℕ} (hj0 : 0 < j) (hjk : j < k) : 0 < sk k j := by
  have hk : (0 : ℝ) < k := by exact_mod_cast (by omega : 0 < k)
  apply Real.sin_pos_of_pos_of_lt_pi
  · have : (0 : ℝ) < j := by exact_mod_cast hj0
    positivity
  · rw [div_lt_iff₀ hk]
    have : (j : ℝ) < k := by exact_mod_cast hjk
    nlinarith [Real.pi_pos]


end Root
end QOU.Observations.QCltMarkovJonesRoot
