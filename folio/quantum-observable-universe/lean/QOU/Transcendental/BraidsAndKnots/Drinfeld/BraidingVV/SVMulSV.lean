import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV.BetainvVV

/-!
# `BraidingVV`, step 10 of 17: `sV_mul_sV`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BraidingVV.lean`.

Archimedean step: T1 sV_mul_sV
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Hecke
variable (c : ℂ)

theorem sV_mul_sV : sV c * sV c = qV c := by
  unfold sV qV; rw [← Complex.exp_add]; ring_nf

end Hecke
end QOU.KZ.Drinfeld
end
