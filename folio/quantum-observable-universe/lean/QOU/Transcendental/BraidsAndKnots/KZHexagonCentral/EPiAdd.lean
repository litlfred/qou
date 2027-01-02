import QOU.Transcendental.BraidsAndKnots.KZHexagonCentral
import QOU.Transcendental.BraidsAndKnots.KZShiftPhi
import QOU.Transcendental.BraidsAndKnots.KZHexagon

/-!
# `KZHexagonCentral`, step 2 of 7: `eπ_add`

Split from `QOU.Transcendental.BraidsAndKnots.KZHexagonCentral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eπ_add
-/


namespace QOU.KZ.KZHexagonCentral

open QOU.KZ.FuchsianFormal QOU.KZ.FuchsianParam QOU.KZ.AssociatorKZ QOU.KZ.KZPentagon
  QOU.KZ.KZHexagon QOU.KZ.KZShiftPhi
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]


theorem eπ_add {X Y : R} (h : Commute X Y) : eπ (X + Y) = eπ X * eπ Y := by
  unfold eπ
  rw [smul_add]
  exact NormedSpace.exp_add_of_commute_of_mem_ball (𝕂 := ℂ) ((h.smul_left _).smul_right _)
    (by rw [NormedSpace.expSeries_radius_eq_top]; exact edist_lt_top _ _)
    (by rw [NormedSpace.expSeries_radius_eq_top]; exact edist_lt_top _ _)


end QOU.KZ.KZHexagonCentral
