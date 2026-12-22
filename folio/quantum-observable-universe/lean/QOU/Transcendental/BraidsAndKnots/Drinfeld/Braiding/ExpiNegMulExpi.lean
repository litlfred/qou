import QOU.Transcendental.BraidsAndKnots.Drinfeld.Monoidal
import QOU.BraidsAndKnots.Drinfeld.LegCombinatorics
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.ExpiMulExpiNeg

/-!
# `Braiding`, step 2 of 8: `expi_neg_mul_expi`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 expi_neg_mul_expi
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.KZPentagon Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

theorem expi_neg_mul_expi {L : Type*} [Fintype L] [DecidableEq L] (M : EndL L) :
    expi (-M) * expi M = 1 := by
  rw [← expi_add (Commute.neg_left (Commute.refl M)), neg_add_cancel]
  simp [expi]

end QOU.KZ.Drinfeld
