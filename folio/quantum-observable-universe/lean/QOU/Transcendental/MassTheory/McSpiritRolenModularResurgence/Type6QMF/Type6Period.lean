import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6QMF.LogT

/-!
# The Type-6 function is a holomorphic quantum modular form: `type6_period`

A step of `Type6QMF`.

Archimedean step: T2 type6_period
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.EisensteinHalf
open scoped Real ComplexConjugate

/-- **The period relation** `f(z) - z⁻¹ f(-1/z) = ψ(z)`. -/
theorem type6_period {z : ℂ} (hz : 0 < z.im) : type6 z - z⁻¹ * type6 (-1 / z) = psi z := by
  have hz0 : z ≠ 0 := fun h => by simp [h] at hz
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have hc := (re_t hz).2
  have ht : -2 * π * I * z = 2 * π / (I / z) := by field_simp; rw [I_sq]; ring
  have h1 := dbl_add_dbl_neg hc ht (re_t hz).1
  have h2 := dbl_sub_dbl_neg hc
  rw [log_t hz] at h1
  have e2 : 2 * π * (I / z) = -2 * π * I * (-1 / z) := by ring
  rw [e2] at h2
  rw [type6_eq_lam, type6_eq_lam, psi]
  set l1 := lam (-2 * π * I * z)
  set l2 := lam (-2 * π * I * (-1 / z))
  have ht0 : -2 * π * I * z ≠ 0 := by simp [hpi, hz0]
  have h3 : l1 = (2 * dbl (I / z) - 2 * π * I * l2 + Real.eulerMascheroniConstant -
      (Real.log (2 * π) + log z - π / 2 * I) + -2 * π * I * z / 4) / (-2 * π * I * z) := by
    rw [eq_div_iff ht0]; linear_combination -h1 - h2
  rw [h3]
  field_simp
  ring

end QOU.MassTheory.McSpiritRolenModularResurgence
