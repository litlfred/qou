import QOU.Transcendental.Observations.QCltMarkovJonesRoot.NuAEig
import QOU.Observations.QCltMarkovJonesRootPath
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe

/-!
# `QCltMarkovJonesRoot`, step 11 of 15: `two_cos_pos`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesRoot` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 two_cos_pos
-/


namespace QOU.Observations.QCltMarkovJonesRoot

open Polynomial Finset
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovShift
open QOU.Observations.QCltMarkovSpectralMeasure QOU.Observations.QCltMarkovJonesSymmetric
open QOU.Observations.QCltMarkovJonesRootPath QOU.Observations.QCltMarkovCumulantsGeneral

section Root

open Real


theorem two_cos_pos {k : ℕ} (hk : 3 ≤ k) : 0 < 2 * Real.cos (π / k) := by
  have hk' : (0 : ℝ) < k := by exact_mod_cast (by omega : 0 < k)
  have : π / k < π / 2 := by
    apply div_lt_div_of_pos_left Real.pi_pos (by norm_num)
    exact_mod_cast (by omega : 2 < k)
  have := Real.cos_pos_of_mem_Ioo ⟨by linarith [div_pos Real.pi_pos hk'], this⟩
  linarith


end Root
end QOU.Observations.QCltMarkovJonesRoot
