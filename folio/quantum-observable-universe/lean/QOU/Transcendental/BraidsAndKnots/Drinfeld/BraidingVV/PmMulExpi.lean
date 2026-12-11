import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV.PpMulExpi

/-!
# `BraidingVV`, step 5 of 17: `Pm_mul_expi`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BraidingVV.lean`.

Archimedean step: T1 Pm_mul_expi
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Hecke
variable (c : ℂ)

theorem Pm_mul_expi : Pm * expi (c • tsl (bL V V) (bR V V)) = tV c • Pm := by
  have h : Pm * (c • tsl (bL V V) (bR V V)) = Pm * ((-(3 * c / 2)) • (1 : EndL _)) := by
    rw [tsl_VV, Matrix.mul_smul, Matrix.mul_sub, Pm_mul_PV, Matrix.mul_smul, Matrix.mul_one,
      Matrix.mul_smul, Matrix.mul_one]
    module
  rw [mul_expi_congr Pm (commute_scalar (-(3 * c / 2)) _).symm h, expi_smul_one, Matrix.mul_smul,
    Matrix.mul_one]
  rfl

end Hecke
end QOU.KZ.Drinfeld
end
