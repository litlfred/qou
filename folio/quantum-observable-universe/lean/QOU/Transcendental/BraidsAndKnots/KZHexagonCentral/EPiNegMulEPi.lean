import QOU.Transcendental.BraidsAndKnots.KZHexagonCentral.HexagonCentral
import QOU.Transcendental.BraidsAndKnots.KZHexagonCentral
import QOU.Transcendental.BraidsAndKnots.KZShiftPhi
import QOU.Transcendental.BraidsAndKnots.KZHexagon

/-!
# `KZHexagonCentral`, step 5 of 7: `eπ_neg_mul_eπ`

Split from `QOU.Transcendental.BraidsAndKnots.KZHexagonCentral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eπ_neg_mul_eπ
-/


namespace QOU.KZ.KZHexagonCentral

open QOU.KZ.FuchsianFormal QOU.KZ.FuchsianParam QOU.KZ.AssociatorKZ QOU.KZ.KZPentagon
  QOU.KZ.KZHexagon QOU.KZ.KZShiftPhi
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]


theorem eπ_neg_mul_eπ (X : R) : eπ (-X) * eπ X = 1 := by
  rw [← eπ_add (Commute.neg_left (Commute.refl X)), neg_add_cancel]
  simp [eπ]


end QOU.KZ.KZHexagonCentral
