import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ExpSquareMul

/-!
# The parameter `q = e^{4πih}` in `ℂ⟦h⟧`

`qO` is the unit `q = e^{4πih}` of `ℂ⟦h⟧`, and `qO_const`: its constant term is `1`.

Archimedean step: T3 `qO_const`
-/

set_option autoImplicit false

namespace KZHolonomy

open ConvergentSeries PowerSeries

/-- `q = e^{4πih}`, the square of `s = e^{2πih}`. -/
noncomputable def qO : ℂ⟦X⟧ˣ := ⟨(sS 1 zero_le_one).1 ^ 2, (siS 1 zero_le_one).1 ^ 2, by
  rw [← mul_pow, show (sS 1 zero_le_one).1 * (siS 1 zero_le_one).1 = (1 : ℂ⟦X⟧) from congrArg Subtype.val (sS_mul one_pos), one_pow], by
  rw [← mul_pow, mul_comm,
    show (sS 1 zero_le_one).1 * (siS 1 zero_le_one).1 = (1 : ℂ⟦X⟧) from congrArg Subtype.val (sS_mul one_pos), one_pow]⟩

theorem qO_const : Units.map (constantCoeff (R := ℂ)).toMonoidHom qO = 1 := Units.ext (by
  change constantCoeff ((sS 1 zero_le_one).1 ^ 2) = 1
  rw [map_pow, ← coeff_zero_eq_constantCoeff_apply]
  change (coeff 0 (mk fun n => (2 * (Real.pi * Complex.I)) ^ n / (n.factorial : ℂ))) ^ 2 = 1
  rw [coeff_mk]; simp)

end KZHolonomy
