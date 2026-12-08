import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV.TVEq

/-!
# `BraidingVV`, step 13 of 17: `qV_eq`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BraidingVV.lean`.

Archimedean step: T1 qV_eq
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Hecke
variable (c : ℂ)

theorem qV_eq : qV c = sV c ^ 2 := by rw [sq, sV_mul_sV]

end Hecke
end QOU.KZ.Drinfeld
end
