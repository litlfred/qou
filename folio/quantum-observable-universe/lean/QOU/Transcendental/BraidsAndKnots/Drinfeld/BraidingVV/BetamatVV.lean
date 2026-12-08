import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV.PmMulExpi

/-!
# `BraidingVV`, step 6 of 17: `βmat_VV`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BraidingVV.lean`.

Archimedean step: T1 βmat_VV
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Hecke
variable (c : ℂ)

theorem βmat_VV : βmat c V V = sV c • Pp - tV c • Pm := by
  rw [βmat, reidx_swapLegs_VV, PV_eq, Matrix.sub_mul, Pp_mul_expi, Pm_mul_expi]

end Hecke
end QOU.KZ.Drinfeld
end
