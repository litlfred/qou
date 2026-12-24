import QOU.Transcendental.Zeta.GammaStandardRelations.GammaNeZeroOfAdmissible

/-!
# `GammaStandardRelations`, step 3 of 11: `isAlgebraic_exp_pi_rat_mul_I`

Split from `QOU.Transcendental.Zeta.GammaStandardRelations` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaStandardRelations.lean`.

Archimedean step: T1 isAlgebraic_exp_pi_rat_mul_I
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

/-- `e^{π i a}` is a root of unity, hence algebraic, for rational `a`. -/
theorem isAlgebraic_exp_pi_rat_mul_I (a : ℚ) : IsAlgebraic ℚ (exp (π * a * I)) := by
  have hden : 0 < 2 * a.den := by positivity
  refine IsAlgebraic.of_pow (n := 2 * a.den) hden ?_
  have : exp (π * a * I) ^ (2 * a.den) = 1 := by
    rw [← exp_nat_mul]
    have hq : ((2 * a.den : ℕ) : ℂ) * (π * a * I) = (a.num : ℂ) * (2 * π * I) := by
      have h := Rat.mul_den_eq_num a
      have h' : ((a : ℂ) * (a.den : ℂ)) = (a.num : ℂ) := by exact_mod_cast h
      push_cast; linear_combination (2 * π * I) * h'
    rw [hq]; exact exp_int_mul_two_pi_mul_I a.num
  rw [this]; exact isAlgebraic_one

end
end QOU.Transcendental.Zeta.GammaStandard
