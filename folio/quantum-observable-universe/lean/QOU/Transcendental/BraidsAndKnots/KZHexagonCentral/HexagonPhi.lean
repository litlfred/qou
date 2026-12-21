import QOU.Transcendental.BraidsAndKnots.KZHexagonCentral.EPiAdd
import QOU.Transcendental.BraidsAndKnots.KZHexagonCentral
import QOU.Transcendental.BraidsAndKnots.KZShiftPhi
import QOU.Transcendental.BraidsAndKnots.KZHexagon

/-!
# `KZHexagonCentral`, step 3 of 7: `hexagon_Φ`

Split from `QOU.Transcendental.BraidsAndKnots.KZHexagonCentral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hexagon_Φ
-/


namespace QOU.KZ.KZHexagonCentral

open QOU.KZ.FuchsianFormal QOU.KZ.FuchsianParam QOU.KZ.AssociatorKZ QOU.KZ.KZPentagon
  QOU.KZ.KZHexagon QOU.KZ.KZShiftPhi
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]


/-- The hexagon with the residue at infinity written through the three-point residues. -/
theorem hexagon_Φ (A B : R) (hA : NonResonant A) (hB : NonResonant B)
    (hC : NonResonant (-A - B)) :
    eπ A * Φ (-A - B) A hC hA * eπ (-A - B) * Φ B (-A - B) hB hC * eπ B * Φ A B hA hB = 1 :=
  hexagon _ _ (fun k hk => (hA k hk).1) (fun k hk => (hB k hk).1) (fun k hk => (hC k hk).1)
    _ _ _ _ _ _
    (H0_zero _ _ hA) (H0_gauge _ _ hA) (H0_zero _ _ hB) (H0_gauge _ _ hB)
    (H0_zero _ _ hB) (H0_gauge _ _ hB) (H0_zero _ _ hC) (H0_gauge _ _ hC)
    (H0_zero _ _ hC) (H0_gauge _ _ hC) (H0_zero _ _ hA) (H0_gauge _ _ hA)


end QOU.KZ.KZHexagonCentral
