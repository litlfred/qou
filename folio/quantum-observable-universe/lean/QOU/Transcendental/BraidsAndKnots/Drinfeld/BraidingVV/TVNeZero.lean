import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV.SVNeZero

/-!
# `BraidingVV`, step 8 of 17: `tV_ne_zero`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BraidingVV.lean`.

Archimedean step: T1 tV_ne_zero
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Hecke
variable (c : ℂ)
theorem tV_ne_zero : tV c ≠ 0 := Complex.exp_ne_zero _

end Hecke
end QOU.KZ.Drinfeld
end
