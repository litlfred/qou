import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.ΒmatNatural
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Pentagon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon.KronExpiOne

/-!
# `Hexagon`, step 10 of 14: `one_kron_expi`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 one_kron_expi
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.DrinfeldAssociator Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section Transport

variable {L L' : Type} [Fintype L] [DecidableEq L] [Fintype L'] [DecidableEq L']
  (Ψ : Associator.{0}) {c : ℂ} (hc : Transcendental ℚ c)

theorem one_kron_expi (M : EndL L') : kron (1 : EndL L) (expi M) = expi (kron 1 M) := by
  have h := NormedSpace.map_exp ℂ (whR L L')
    (LinearMap.continuous_of_finiteDimensional (whR L L').toLinearMap)
    (((Real.pi : ℂ) * Complex.I) • M)
  unfold expi
  rw [← kron_smul_right]
  exact h

end Transport

end QOU.KZ.Drinfeld
