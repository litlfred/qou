import QOU.Transcendental.BraidsAndKnots.Drinfeld.Monoidal
import QOU.BraidsAndKnots.Drinfeld.LegCombinatorics
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.EquivariantΒmat

/-!
# `Braiding`, step 7 of 8: `equivariant_βinv`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 equivariant_βinv
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.KZPentagon Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable (c : ℂ)

theorem equivariant_βinv (X Y : Obj) : Equivariant (βinv c X Y) := by
  intro a _
  rw [ρ_eq_diag, ρ_eq_diag, βinv, ← Matrix.mul_assoc,
    (commute_expi ((commute_diag_tsl (disj_bLR X Y) a).smul_right c).neg_right).eq,
    Matrix.mul_assoc, Matrix.mul_assoc]
  congr 1
  exact (reidx_diag (swapLegs X Y).symm a).symm

end QOU.KZ.Drinfeld
