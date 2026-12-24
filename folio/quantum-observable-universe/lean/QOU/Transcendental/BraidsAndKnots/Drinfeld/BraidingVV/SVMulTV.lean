import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV.SVMulSV

/-!
# `BraidingVV`, step 11 of 17: `sV_mul_tV`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BraidingVV.lean`.

Archimedean step: T1 sV_mul_tV
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Hecke
variable (c : ℂ)

theorem sV_mul_tV : sV c * tV c = (qV c)⁻¹ := by
  unfold sV tV qV; rw [← Complex.exp_add, ← Complex.exp_neg]; ring_nf

end Hecke
end QOU.KZ.Drinfeld
end
