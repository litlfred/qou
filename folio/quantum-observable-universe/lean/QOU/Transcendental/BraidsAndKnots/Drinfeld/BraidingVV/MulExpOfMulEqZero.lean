import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Natural
import Mathlib.Analysis.SpecialFunctions.Complex.Log

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `BraidingVV`, step 1 of 17: `mul_exp_of_mul_eq_zero`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BraidingVV.lean`.

Archimedean step: T1 mul_exp_of_mul_eq_zero
-/

noncomputable section

namespace QOU.KZ.Drinfeld

open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section Annihilate

variable {m L : Type*} [Fintype L] [DecidableEq L]

/-- If `A * D = 0` then `A * exp D = A`. -/
theorem mul_exp_of_mul_eq_zero (A : Matrix m (L → Fin 2) ℂ) (D : EndL L) (h : A * D = 0) :
    A * NormedSpace.exp D = A := by
  have hpow : ∀ n : ℕ, A * D ^ (n + 1) = 0 := fun n => by
    rw [pow_succ', ← Matrix.mul_assoc, h, Matrix.zero_mul]
  let g : EndL L →+ Matrix m (L → Fin 2) ℂ :=
    { toFun := fun M => A * M, map_zero' := Matrix.mul_zero A, map_add' := Matrix.mul_add A }
  have hg : Continuous g := continuous_const.matrix_mul continuous_id
  have hs := ((NormedSpace.expSeries_summable' (𝕂 := ℂ) D).hasSum.map g hg).tsum_eq
  rw [NormedSpace.exp_eq_tsum (𝕂 := ℂ)]
  show g _ = A
  rw [← hs, tsum_eq_single 0]
  · simp [g]
  · intro n hn
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
    simp [g, Matrix.mul_smul, hpow k]

end Annihilate
end QOU.KZ.Drinfeld
end
