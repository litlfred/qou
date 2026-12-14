import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV.MulExpOfMulEqZero

/-!
# `BraidingVV`, step 2 of 17: `mul_expi_congr`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BraidingVV.lean`.

Archimedean step: T1 mul_expi_congr
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Annihilate
variable {m L : Type*} [Fintype L] [DecidableEq L]

/-- If `A * X = A * Y` with `X`, `Y` commuting, then `A * expi X = A * expi Y`. -/
theorem mul_expi_congr (A : Matrix m (L → Fin 2) ℂ) {X Y : EndL L} (hXY : Commute X Y)
    (h : A * X = A * Y) : A * expi X = A * expi Y := by
  have hX : X = (X - Y) + Y := by abel
  have hc : Commute (X - Y) Y := (hXY.sub_left (Commute.refl Y))
  rw [hX, expi_add hc, ← Matrix.mul_assoc]
  congr 1
  apply mul_exp_of_mul_eq_zero
  rw [Matrix.mul_smul, Matrix.mul_sub, h, sub_self, smul_zero]

end Annihilate

end QOU.KZ.Drinfeld
end
