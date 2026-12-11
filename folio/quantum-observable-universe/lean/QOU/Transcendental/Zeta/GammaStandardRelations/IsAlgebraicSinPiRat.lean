import QOU.Transcendental.Zeta.GammaStandardRelations.IsAlgebraicExpPiRatMulI

/-!
# `GammaStandardRelations`, step 4 of 11: `isAlgebraic_sin_pi_rat`

Split from `QOU.Transcendental.Zeta.GammaStandardRelations` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaStandardRelations.lean`.

Archimedean step: T1 isAlgebraic_sin_pi_rat
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

/-- `sin(πa)` is algebraic for rational `a`. -/
theorem isAlgebraic_sin_pi_rat (a : ℚ) : IsAlgebraic ℚ (sin (π * a)) := by
  have hI : IsAlgebraic ℚ I := by
    refine IsAlgebraic.of_pow (n := 2) (by norm_num) ?_
    rw [I_sq]; exact (isAlgebraic_one).neg
  have he := isAlgebraic_exp_pi_rat_mul_I a
  have he' : IsAlgebraic ℚ (exp (-(π * a) * I)) := by
    have : exp (-(π * a) * I) = (exp (π * a * I))⁻¹ := by rw [← exp_neg]; ring_nf
    rw [this]; exact he.inv
  have h2 : IsAlgebraic ℚ ((2 : ℂ)⁻¹) := by
    have : ((2 : ℂ)⁻¹) = algebraMap ℚ ℂ (2⁻¹) := by simp
    rw [this]; exact isAlgebraic_algebraMap _
  rw [sin, div_eq_mul_inv]
  exact (((he'.add he.neg).mul hI).mul h2)

end
end QOU.Transcendental.Zeta.GammaStandard
