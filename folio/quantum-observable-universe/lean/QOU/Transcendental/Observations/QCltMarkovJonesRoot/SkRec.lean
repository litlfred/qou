import QOU.Transcendental.Observations.QCltMarkovJonesRoot.SkPos
import QOU.Observations.QCltMarkovJonesRootPath
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe

/-!
# `QCltMarkovJonesRoot`, step 7 of 15: `sk_rec`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesRoot` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sk_rec
-/


namespace QOU.Observations.QCltMarkovJonesRoot

open Polynomial Finset
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovShift
open QOU.Observations.QCltMarkovSpectralMeasure QOU.Observations.QCltMarkovJonesSymmetric
open QOU.Observations.QCltMarkovJonesRootPath QOU.Observations.QCltMarkovCumulantsGeneral

section Root

open Real


theorem sk_rec (k j : ℕ) : sk k j + sk k (j + 2) = 2 * Real.cos (π / k) * sk k (j + 1) := by
  unfold sk
  have h1 : (j : ℝ) * π / k = ((j + 1 : ℕ) : ℝ) * π / k - π / k := by push_cast; ring
  have h2 : ((j + 2 : ℕ) : ℝ) * π / k = ((j + 1 : ℕ) : ℝ) * π / k + π / k := by push_cast; ring
  rw [h1, h2, Real.sin_sub, Real.sin_add]
  ring

/-- The Perron–Frobenius amplitude on vertex `j` of `A_{k−1}` (height `j + 1`). -/
noncomputable def nuA (k : ℕ) (j : Fin (k - 1)) : ℝ := √(sk k (j.val + 1))


end Root
end QOU.Observations.QCltMarkovJonesRoot
