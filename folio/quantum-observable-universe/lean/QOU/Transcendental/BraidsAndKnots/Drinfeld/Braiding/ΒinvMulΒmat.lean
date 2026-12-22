import QOU.Transcendental.BraidsAndKnots.Drinfeld.Monoidal
import QOU.BraidsAndKnots.Drinfeld.LegCombinatorics
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.ΒmatMulΒinv

/-!
# `Braiding`, step 5 of 8: `βinv_mul_βmat`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 βinv_mul_βmat
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.KZPentagon Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable (c : ℂ)

theorem βinv_mul_βmat (X Y : Obj) : βinv c X Y * βmat c X Y = 1 := by
  rw [βmat, βinv, Matrix.mul_assoc, ← Matrix.mul_assoc (reidx _), reidx_mul,
    Equiv.self_trans_symm, reidx_refl, Matrix.one_mul, expi_neg_mul_expi]

end QOU.KZ.Drinfeld
