import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV.MulExpiCongr

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `BraidingVV`, step 3 of 17: `expi_smul_one`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BraidingVV.lean`.

Archimedean step: T1 expi_smul_one
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-! ### The braiding on `V ⊗ V` -/

section Hecke

/-- `exp(iπ r·1) = e^{iπr}·1`. -/
theorem expi_smul_one {L : Type*} [Fintype L] [DecidableEq L] (r : ℂ) :
    expi (r • (1 : EndL L)) = Complex.exp (Real.pi * Complex.I * r) • 1 := by
  unfold expi
  rw [smul_smul, ← Algebra.algebraMap_eq_smul_one, ← NormedSpace.algebraMap_exp_comm,
    ← Complex.exp_eq_exp_ℂ, Algebra.algebraMap_eq_smul_one]

end Hecke
end QOU.KZ.Drinfeld
end
