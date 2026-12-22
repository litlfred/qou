import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.ΒmatNatural
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Pentagon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon.ExpiScalarMul

/-!
# `Hexagon`, step 4 of 14: `expi_tsl`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 expi_tsl
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.DrinfeldAssociator Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section Block

variable {L : Type} [Fintype L] [DecidableEq L] (Ψ : Associator.{0}) {c : ℂ}
  (hc : Transcendental ℚ c)

omit Ψ hc in
/-- `e^{iπℏ t^{sl}} = e^{iπℏ t} · e^{−iπℏ|S||T|/2}`. -/
theorem expi_tsl {S T : Finset L} (h : Disjoint S T) :
    expi (c • tsl S T) = expi (c • tB ℂ 2 S T) *
      expi ((-(c * ((1 / 2 : ℂ) * (S.card * T.card : ℕ)))) • (1 : EndL L)) := by
  rw [← expi_add (commute_scalar _ _).symm, tB_eq_tsl h, smul_add, smul_smul, neg_smul,
    add_neg_cancel_right]

end Block

end QOU.KZ.Drinfeld
