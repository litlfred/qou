import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV.ExpiSmulOne

/-!
# `BraidingVV`, step 4 of 17: `Pp_mul_expi`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BraidingVV.lean`.

Archimedean step: T1 Pp_mul_expi
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Hecke

variable (c : ℂ)

/-- `e^{iπℏ/2}`, the eigenvalue of `β_{V,V}` on `Sym² V`. -/
def sV : ℂ := Complex.exp (Real.pi * Complex.I * (c / 2))
/-- `e^{−3iπℏ/2}`, minus the eigenvalue of `β_{V,V}` on `Λ² V`. -/
def tV : ℂ := Complex.exp (Real.pi * Complex.I * (-(3 * c / 2)))
/-- `q = e^{iπℏ}`. -/
def qV : ℂ := Complex.exp (Real.pi * Complex.I * c)

theorem Pp_mul_expi : Pp * expi (c • tsl (bL V V) (bR V V)) = sV c • Pp := by
  have h : Pp * (c • tsl (bL V V) (bR V V)) = Pp * ((c / 2) • (1 : EndL _)) := by
    rw [tsl_VV, Matrix.mul_smul, Matrix.mul_sub, Pp_mul_PV, Matrix.mul_smul, Matrix.mul_one,
      Matrix.mul_smul, Matrix.mul_one]
    module
  rw [mul_expi_congr Pp (commute_scalar (c / 2) _).symm h, expi_smul_one, Matrix.mul_smul,
    Matrix.mul_one]
  rfl

end Hecke
end QOU.KZ.Drinfeld
end
