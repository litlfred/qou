import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.ΒmatNatural
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Pentagon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon.KronΒmatOne

/-!
# `Hexagon`, step 12 of 14: `one_kron_βmat`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 one_kron_βmat
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.DrinfeldAssociator Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section Whiskered

variable (c : ℂ)

theorem one_kron_βmat (X Y : Obj) (M : Type) [Fintype M] [DecidableEq M] :
    kron (1 : EndL M) (βmat c X Y) =
      reidx (Equiv.sumCongr (Equiv.refl M) (swapLegs X Y)) *
        expi (c • tsl ((bL X Y).map Function.Embedding.inr) ((bR X Y).map Function.Embedding.inr)) := by
  rw [βmat, one_kron_mul, one_kron_reidx, one_kron_expi, kron_smul_right, one_kron_tsl]

end Whiskered

end QOU.KZ.Drinfeld
