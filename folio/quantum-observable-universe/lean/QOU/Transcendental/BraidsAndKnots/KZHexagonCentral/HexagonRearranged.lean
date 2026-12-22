import QOU.Transcendental.BraidsAndKnots.KZHexagonCentral.EPiMulEPiNeg
import QOU.Transcendental.BraidsAndKnots.KZHexagonCentral
import QOU.Transcendental.BraidsAndKnots.KZShiftPhi
import QOU.Transcendental.BraidsAndKnots.KZHexagon

/-!
# `KZHexagonCentral`, step 7 of 7: `hexagon_rearranged`

Split from `QOU.Transcendental.BraidsAndKnots.KZHexagonCentral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hexagon_rearranged
-/


namespace QOU.KZ.KZHexagonCentral

open QOU.KZ.FuchsianFormal QOU.KZ.FuchsianParam QOU.KZ.AssociatorKZ QOU.KZ.KZPentagon
  QOU.KZ.KZHexagon QOU.KZ.KZShiftPhi
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]


/-- **The hexagon, rearranged.** If `T = A + B + C` commutes with `A, B, C` and the central
hexagon holds, then `Φ(B, C) e^{iπ(A+C)} Φ(A, B) = e^{iπC} Φ(A, C) e^{iπA}`, where
`e^{iπX} = eπ(−X)`. This is the shape of Mathlib's `hexagon_forward`. -/
theorem hexagon_rearranged (A B C : R) (hA : NonResonant A) (hB : NonResonant B)
    (hC : NonResonant C) (hTA : Commute (A + B + C) A) (hTB : Commute (A + B + C) B)
    (hTC : Commute (A + B + C) C)
    (H : eπ A * Φ C A hC hA * eπ C * Φ B C hB hC * eπ B * Φ A B hA hB = eπ (A + B + C)) :
    Φ B C hB hC * eπ (-(A + C)) * Φ A B hA hB = eπ (-C) * Φ A C hA hC * eπ (-A) := by
  set T := A + B + C with hT
  have hBAC : Commute B (A + C) := by
    have : A + C = T - B := by rw [hT]; abel
    rw [this]; exact (hTB.symm).sub_right (Commute.refl B)
  have heB : eπ B = eπ T * eπ (-(A + C)) := by
    have : T = B + (A + C) := by rw [hT]; abel
    rw [this, eπ_add hBAC, mul_assoc, eπ_mul_eπ_neg, mul_one]
  have hinv := (KZShiftPhi.Φ_swap_mul A C hA hC).2
  -- left-multiply `H` by `e^{iπC} Φ(A, C) e^{iπA}`
  have H2 : Φ B C hB hC * eπ B * Φ A B hA hB = eπ (-C) * Φ A C hA hC * eπ (-A) * eπ T := by
    rw [← H]
    simp only [mul_assoc]
    rw [← mul_assoc (eπ (-A)) (eπ A), eπ_neg_mul_eπ, one_mul, ← mul_assoc (Φ A C hA hC),
      hinv, one_mul, ← mul_assoc (eπ (-C)) (eπ C), eπ_neg_mul_eπ, one_mul]
  -- `e^{-iπT}` is central
  have cT : ∀ {X : R}, Commute T X → Commute (eπ T) X := fun h => (commute_eπ h.symm).symm
  have c1 : Commute (eπ T) (Φ B C hB hC) := cT (commute_Φ hB hC hTB hTC)
  have c2 : Commute (eπ T) (eπ (-C)) := cT (commute_eπ hTC.neg_right)
  have c3 : Commute (eπ T) (Φ A C hA hC) := cT (commute_Φ hA hC hTA hTC)
  have c4 : Commute (eπ T) (eπ (-A)) := cT (commute_eπ hTA.neg_right)
  rw [heB] at H2
  have H3 : eπ T * (Φ B C hB hC * eπ (-(A + C)) * Φ A B hA hB) =
      eπ T * (eπ (-C) * Φ A C hA hC * eπ (-A)) := by
    calc eπ T * (Φ B C hB hC * eπ (-(A + C)) * Φ A B hA hB)
        = Φ B C hB hC * (eπ T * eπ (-(A + C))) * Φ A B hA hB := by
          rw [← mul_assoc, ← mul_assoc, c1.eq, mul_assoc (Φ B C hB hC)]
      _ = eπ (-C) * Φ A C hA hC * eπ (-A) * eπ T := by rw [← H2]
      _ = _ := by
          rw [mul_assoc (eπ (-C) * Φ A C hA hC), ← c4.eq, ← mul_assoc, mul_assoc (eπ (-C)),
            ← c3.eq, ← mul_assoc, ← c2.eq]; simp only [mul_assoc]
  have hu : eπ (-T) * eπ T = 1 := eπ_neg_mul_eπ T
  calc _ = eπ (-T) * (eπ T * (Φ B C hB hC * eπ (-(A + C)) * Φ A B hA hB)) := by
        rw [← mul_assoc, hu, one_mul]
    _ = _ := by rw [H3, ← mul_assoc, hu, one_mul]


end QOU.KZ.KZHexagonCentral
