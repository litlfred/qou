import QOU.Transcendental.Observations.QCltMarkovJonesRoot.TwoCosPos
import QOU.Observations.QCltMarkovJonesRootPath
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe

/-!
# `QCltMarkovJonesRoot`, step 12 of 15: `one_lt_two_cos`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesRoot` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 one_lt_two_cos
-/


namespace QOU.Observations.QCltMarkovJonesRoot

open Polynomial Finset
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovShift
open QOU.Observations.QCltMarkovSpectralMeasure QOU.Observations.QCltMarkovJonesSymmetric
open QOU.Observations.QCltMarkovJonesRootPath QOU.Observations.QCltMarkovCumulantsGeneral

section Root

open Real


theorem one_lt_two_cos {k : ℕ} (hk : 4 ≤ k) : 1 < 2 * Real.cos (π / k) := by
  have hk' : (0 : ℝ) < k := by exact_mod_cast (by omega : 0 < k)
  have hlt : π / k < π / 3 := by
    apply div_lt_div_of_pos_left Real.pi_pos (by norm_num)
    exact_mod_cast (by omega : 3 < k)
  have := Real.cos_lt_cos_of_nonneg_of_le_pi (div_pos Real.pi_pos hk').le
    (by linarith [Real.pi_pos]) hlt
  rw [Real.cos_pi_div_three] at this
  linarith


end Root
end QOU.Observations.QCltMarkovJonesRoot
