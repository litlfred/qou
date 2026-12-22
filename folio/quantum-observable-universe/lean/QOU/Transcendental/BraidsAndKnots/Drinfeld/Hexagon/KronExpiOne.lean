import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.ΒmatNatural
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Pentagon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon.ΦtMulReidx

/-!
# `Hexagon`, step 9 of 14: `kron_expi_one`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 kron_expi_one
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.DrinfeldAssociator Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section Transport

variable {L L' : Type} [Fintype L] [DecidableEq L] [Fintype L'] [DecidableEq L']
  (Ψ : Associator.{0}) {c : ℂ} (hc : Transcendental ℚ c)

theorem kron_expi_one (M : EndL L) : kron (expi M) (1 : EndL L') = expi (kron M 1) := by
  have h := NormedSpace.map_exp ℂ (whL L L')
    (LinearMap.continuous_of_finiteDimensional (whL L L').toLinearMap)
    (((Real.pi : ℂ) * Complex.I) • M)
  unfold expi
  rw [← kron_smul_left]
  exact h

end Transport

end QOU.KZ.Drinfeld
