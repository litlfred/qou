import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.ΒmatNatural
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Pentagon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon.ExpiTslMulReidx

/-!
# `Hexagon`, step 8 of 14: `Φt_mul_reidx`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 Φt_mul_reidx
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.DrinfeldAssociator Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section Transport

variable {L L' : Type} [Fintype L] [DecidableEq L] [Fintype L'] [DecidableEq L']
  (Ψ : Associator.{0}) {c : ℂ} (hc : Transcendental ℚ c)

include Ψ hc in
theorem Φt_mul_reidx (e : L ≃ L') (S T U V : Finset L') :
    Φt Ψ hc S T U V * reidx e =
      reidx e * Φt Ψ hc (S.map e.symm.toEmbedding) (T.map e.symm.toEmbedding)
        (U.map e.symm.toEmbedding) (V.map e.symm.toEmbedding) := by
  have h := reidx_Φt Ψ hc e.symm S T U V
  calc Φt Ψ hc S T U V * reidx e = reidx e * (reidx e.symm * Φt Ψ hc S T U V) * reidx e := by
        rw [← Matrix.mul_assoc, reidx_mul, Equiv.symm_trans_self, reidx_refl, Matrix.one_mul]
    _ = _ := by
        rw [h, Matrix.mul_assoc, Matrix.mul_assoc, reidx_mul, Equiv.self_trans_symm, reidx_refl,
          Matrix.mul_one]

end Transport

end QOU.KZ.Drinfeld
