import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.ΒmatNatural
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Pentagon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon.ReidxExpiTsl

/-!
# `Hexagon`, step 7 of 14: `expi_tsl_mul_reidx`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 expi_tsl_mul_reidx
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.DrinfeldAssociator Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section Transport

variable {L L' : Type} [Fintype L] [DecidableEq L] [Fintype L'] [DecidableEq L']
  (Ψ : Associator.{0}) {c : ℂ} (hc : Transcendental ℚ c)

theorem expi_tsl_mul_reidx (e : L ≃ L') (S T : Finset L') :
    expi (c • tsl S T) * reidx e =
      reidx e * expi (c • tsl (S.map e.symm.toEmbedding) (T.map e.symm.toEmbedding)) := by
  have h := reidx_expi_tsl (c := c) e.symm S T
  calc expi (c • tsl S T) * reidx e = reidx e * (reidx e.symm * expi (c • tsl S T)) * reidx e := by
        rw [← Matrix.mul_assoc, reidx_mul, Equiv.symm_trans_self, reidx_refl, Matrix.one_mul]
    _ = _ := by
        rw [h, Matrix.mul_assoc, Matrix.mul_assoc, reidx_mul, Equiv.self_trans_symm, reidx_refl,
          Matrix.mul_one]

end Transport

end QOU.KZ.Drinfeld
