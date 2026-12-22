import QOU.Transcendental.BraidsAndKnots.Drinfeld.Monoidal
import QOU.BraidsAndKnots.Drinfeld.LegCombinatorics
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding

/-!
# `Braiding`, step 1 of 8: `expi_mul_expi_neg`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 expi_mul_expi_neg
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.KZPentagon Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

theorem expi_mul_expi_neg {L : Type*} [Fintype L] [DecidableEq L] (M : EndL L) :
    expi M * expi (-M) = 1 := by
  rw [← expi_add (Commute.neg_right (Commute.refl M)), add_neg_cancel]
  simp [expi]

end QOU.KZ.Drinfeld
