import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.ΒmatNatural
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Pentagon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon.OneKronExpi

/-!
# `Hexagon`, step 11 of 14: `kron_βmat_one`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 kron_βmat_one
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.DrinfeldAssociator Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section Whiskered

variable (c : ℂ)

theorem kron_βmat_one (X Y : Obj) (M : Type) [Fintype M] [DecidableEq M] :
    kron (βmat c X Y) (1 : EndL M) =
      reidx (Equiv.sumCongr (swapLegs X Y) (Equiv.refl M)) *
        expi (c • tsl ((bL X Y).map Function.Embedding.inl) ((bR X Y).map Function.Embedding.inl)) := by
  rw [βmat, kron_mul_one, kron_reidx_one, kron_expi_one, kron_smul_left, kron_tsl_one]

end Whiskered

end QOU.KZ.Drinfeld
