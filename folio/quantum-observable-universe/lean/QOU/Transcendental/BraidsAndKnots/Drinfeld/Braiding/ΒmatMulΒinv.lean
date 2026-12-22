import QOU.Transcendental.BraidsAndKnots.Drinfeld.Monoidal
import QOU.BraidsAndKnots.Drinfeld.LegCombinatorics
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.CommuteExpi

/-!
# `Braiding`, step 4 of 8: `βmat_mul_βinv`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 βmat_mul_βinv
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.KZPentagon Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable (c : ℂ)

theorem βmat_mul_βinv (X Y : Obj) : βmat c X Y * βinv c X Y = 1 := by
  rw [βmat, βinv, Matrix.mul_assoc, ← Matrix.mul_assoc (expi _), expi_mul_expi_neg,
    Matrix.one_mul, reidx_mul, Equiv.symm_trans_self, reidx_refl]

end QOU.KZ.Drinfeld
