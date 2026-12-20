import QOU.Transcendental.BraidsAndKnots.KZHexagonCentral.HexagonPhi
import QOU.Transcendental.BraidsAndKnots.KZHexagonCentral
import QOU.Transcendental.BraidsAndKnots.KZShiftPhi
import QOU.Transcendental.BraidsAndKnots.KZHexagon

/-!
# `KZHexagonCentral`, step 4 of 7: `hexagon_central`

Split from `QOU.Transcendental.BraidsAndKnots.KZHexagonCentral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hexagon_central
-/


namespace QOU.KZ.KZHexagonCentral

open QOU.KZ.FuchsianFormal QOU.KZ.FuchsianParam QOU.KZ.AssociatorKZ QOU.KZ.KZPentagon
  QOU.KZ.KZHexagon QOU.KZ.KZShiftPhi
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]


/-- **The central hexagon.** If `T = A + B + C'` commutes with `A`, `B`, `C'`, then
`e^{−iπA} Φ(C', A) e^{−iπC'} Φ(B, C') e^{−iπB} Φ(A, B) = e^{−iπT}`. -/
theorem hexagon_central (A B C' : R) (hA : NonResonant A) (hB : NonResonant B)
    (hC' : NonResonant C') (hC : NonResonant (-A - B))
    (hTA : Commute (A + B + C') A) (hTB : Commute (A + B + C') B)
    (hTC : Commute (A + B + C') C') :
    eπ A * Φ C' A hC' hA * eπ C' * Φ B C' hB hC' * eπ B * Φ A B hA hB = eπ (A + B + C') := by
  set T := A + B + C' with hTdef
  have eC : -A - B = C' + -T := by rw [hTdef]; abel
  have hC'' : NonResonant (C' + -T) := eC ▸ hC
  have zA : Commute (-T) A := hTA.neg_left
  have zB : Commute (-T) B := hTB.neg_left
  have zC : Commute (-T) C' := hTC.neg_left
  have s1 : Φ (-A - B) A hC hA = Φ C' A hC' hA :=
    (Φ_congr eC rfl hC hA hC'' hA).trans (Φ_shift_left C' A (-T) hC' hA hC'' zC zA)
  have s2 : Φ B (-A - B) hB hC = Φ B C' hB hC' :=
    (Φ_congr rfl eC hB hC hB hC'').trans (Φ_shift_right B C' (-T) hB hC' hC'' zB zC)
  have s3 : eπ (-A - B) = eπ C' * eπ (-T) := by rw [eC, eπ_add zC.symm]
  have H := hexagon_Φ A B hA hB hC
  rw [s1, s2, s3] at H
  -- move the central factor `e^{iπT}` to the right
  have cT1 : Commute (eπ (-T)) (Φ B C' hB hC') :=
    (commute_eπ (commute_Φ hB hC' zB zC).symm).symm
  have cT2 : Commute (eπ (-T)) (eπ B) := (commute_eπ (commute_eπ zB).symm).symm
  have cT3 : Commute (eπ (-T)) (Φ A B hA hB) := (commute_eπ (commute_Φ hA hB zA zB).symm).symm
  set X := eπ A * Φ C' A hC' hA * eπ C' * Φ B C' hB hC' * eπ B * Φ A B hA hB
  have hX : X * eπ (-T) = 1 := by
    rw [← H]
    simp only [X, mul_assoc, cT3.eq, cT2.eq, cT1.eq]
  have hinv : eπ (-T) * eπ T = 1 := by
    rw [← eπ_add (Commute.neg_left (Commute.refl T)), neg_add_cancel]
    simp [eπ]
  calc X = X * (eπ (-T) * eπ T) := by rw [hinv, mul_one]
    _ = eπ T := by rw [← mul_assoc, hX, one_mul]


end QOU.KZ.KZHexagonCentral
