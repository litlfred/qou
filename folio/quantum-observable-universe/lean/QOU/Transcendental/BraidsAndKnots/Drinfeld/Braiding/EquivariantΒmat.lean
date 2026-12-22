import QOU.Transcendental.BraidsAndKnots.Drinfeld.Monoidal
import QOU.BraidsAndKnots.Drinfeld.LegCombinatorics
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.ΒinvMulΒmat

/-!
# `Braiding`, step 6 of 8: `equivariant_βmat`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 equivariant_βmat
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.KZPentagon Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable (c : ℂ)

theorem equivariant_βmat (X Y : Obj) : Equivariant (βmat c X Y) := by
  intro a _
  rw [ρ_eq_diag, ρ_eq_diag, βmat, ← Matrix.mul_assoc, ← reidx_diag, Matrix.mul_assoc,
    (commute_expi ((commute_diag_tsl (disj_bLR X Y) a).smul_right c)).eq, Matrix.mul_assoc]

end QOU.KZ.Drinfeld
