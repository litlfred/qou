import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV.BetamatVV

/-!
# `BraidingVV`, step 7 of 17: `sV_ne_zero`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BraidingVV.lean`.

Archimedean step: T1 sV_ne_zero
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Hecke
variable (c : ℂ)

theorem sV_ne_zero : sV c ≠ 0 := Complex.exp_ne_zero _

end Hecke
end QOU.KZ.Drinfeld
end
