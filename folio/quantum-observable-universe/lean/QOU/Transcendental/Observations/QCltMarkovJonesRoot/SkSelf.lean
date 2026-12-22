import QOU.Transcendental.Observations.QCltMarkovJonesRoot.SkZero
import QOU.Transcendental.Observations.QCltMarkovJonesRoot.KolmogorovGraph
import QOU.Observations.QCltMarkovJonesRootPath
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe

/-!
# `QCltMarkovJonesRoot`, step 5 of 15: `sk_self`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesRoot` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sk_self
-/


namespace QOU.Observations.QCltMarkovJonesRoot

open Polynomial Finset
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovShift
open QOU.Observations.QCltMarkovSpectralMeasure QOU.Observations.QCltMarkovJonesSymmetric
open QOU.Observations.QCltMarkovJonesRootPath QOU.Observations.QCltMarkovCumulantsGeneral

section Root

open Real


theorem sk_self {k : ℕ} (hk : k ≠ 0) : sk k k = 0 := by
  unfold sk
  have hk' : (k : ℝ) ≠ 0 := by exact_mod_cast hk
  rw [show (k : ℝ) * π / k = π by field_simp]
  exact Real.sin_pi


end Root
end QOU.Observations.QCltMarkovJonesRoot
