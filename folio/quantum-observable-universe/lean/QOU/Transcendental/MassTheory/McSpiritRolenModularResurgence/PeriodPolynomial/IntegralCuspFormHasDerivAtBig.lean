import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.PeriodPolynomial.IntegralCuspFormHasDerivAtPrim

/-!
# `IntegralCuspForm.hasDerivAt_big`

A step of `PeriodPolynomial`.

Archimedean step: T2 IntegralCuspForm.hasDerivAt_big
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

variable {N k : ℕ} (F : IntegralCuspForm N k)

/-- A primitive in `z` of `f(z) (X - z)^n`, a polynomial in `X`. -/
noncomputable def IntegralCuspForm.big (n : ℕ) (X z : ℂ) : ℂ :=
  ∑ j ∈ Finset.range (n + 1), (n.descFactorial j : ℂ) * (X - z) ^ (n - j) * F.prim (j + 1) z

theorem IntegralCuspForm.hasDerivAt_big (n : ℕ) (X : ℂ) {z : ℂ} (hz : 0 < z.im) :
    HasDerivAt (F.big n X) ((X - z) ^ n * F.f z) z := by
  let T : ℕ → ℂ := fun j => (n.descFactorial j : ℂ) * (X - z) ^ (n - j) * F.prim j z
  have h1 : ∀ j ∈ Finset.range (n + 1), HasDerivAt
      (fun z => (n.descFactorial j : ℂ) * (X - z) ^ (n - j) * F.prim (j + 1) z)
      (T j - T (j + 1)) z := fun j hj => by
    have h2 : HasDerivAt (fun z => X - z) (-1) z := by
      simpa using (hasDerivAt_id z).const_sub X
    refine (((h2.pow (n - j)).const_mul (n.descFactorial j : ℂ)).mul
      (F.hasDerivAt_prim j hz)).congr_deriv ?_
    simp only [T, Nat.descFactorial_succ, Nat.cast_mul, Nat.sub_sub, Pi.pow_apply]
    ring
  have h3 := HasDerivAt.fun_sum h1
  rw [Finset.sum_range_sub'] at h3
  refine h3.congr_deriv ?_
  simp only [T, Nat.descFactorial_zero, Nat.sub_zero, Nat.cast_one, one_mul,
    Nat.descFactorial_of_lt (Nat.lt_succ_self n), Nat.cast_zero, zero_mul, sub_zero]
  rw [F.f_eq hz, prim]; simp

end QOU.MassTheory.McSpiritRolenModularResurgence
