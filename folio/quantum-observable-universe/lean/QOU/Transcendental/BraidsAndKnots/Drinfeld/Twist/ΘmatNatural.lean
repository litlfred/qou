import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon.HexagonRevMat
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braided
import MathlibExt.Ribbon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist.EquivariantΘinv

/-!
# `Twist`, step 2 of 6: `θmat_natural`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 θmat_natural
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section TwistMat

variable (c : ℂ)

theorem θmat_natural {X Y : Obj} (f : X ⟶ Y) : f.1 * θmat c X = θmat c Y * f.1 := by
  have ht : f.1 * tsl (univ : Finset (Leaves X)) univ = tsl (univ : Finset (Leaves Y)) univ * f.1 :=
    intertwine_tsl _ (fun a ha => by rw [blk_univ, blk_univ, ← ρ_eq_diag, ← ρ_eq_diag, f.2 a ha])
      (fun a ha => by rw [blk_univ, blk_univ, ← ρ_eq_diag, ← ρ_eq_diag, f.2 a ha])
  unfold θmat expi
  apply KZIntertwine.exp_intertwine
  rw [Matrix.mul_smul, Matrix.mul_smul, ht, Matrix.smul_mul, Matrix.smul_mul]

end TwistMat

end QOU.KZ.Drinfeld
