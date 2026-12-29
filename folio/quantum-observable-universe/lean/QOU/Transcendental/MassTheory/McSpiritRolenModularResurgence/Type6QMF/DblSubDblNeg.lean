import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6QMF.Type6EqLam

/-!
# The Type-6 function is a holomorphic quantum modular form: `dbl_sub_dbl_neg`

A step of `Type6QMF`.

Archimedean step: T2 dbl_sub_dbl_neg
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.EisensteinHalf
open scoped Real ComplexConjugate

theorem dbl_sub_dbl_neg {c : ℂ} (hc : 0 < c.re) :
    dbl c - dbl (-c) = 2 * π * I * lam (2 * π * c) := by
  have hs1 := summable_term (.inl hc.ne')
  have hs2 := summable_term (c := -c) (.inl (by simpa using hc.ne'))
  have hr : 0 < (2 * π * c).re := by
    have : (2 * π * c).re = 2 * π * c.re := by simp
    rw [this]; have := Real.pi_pos; positivity
  have h1 := (hs1.sub hs2).hasSum.prod_fiberwise (g := fun m : ℕ =>
    2 * π * I / (exp (2 * π * (c * (m + 1))) - 1)) fun m => by
      refine (hasSum_jump (a := c * (m + 1)) (by
        simpa using mul_pos hc m.cast_add_one_pos)).congr_fun
        fun j => ?_
      simp only [neg_mul]
  rw [hs1.tsum_sub hs2] at h1
  refine h1.unique (((hasSum_lam hr).mul_left (2 * π * I)).congr_fun fun m => ?_)
  rw [mul_one_div, show (2 * π * (c * (m + 1)) : ℂ) = (m + 1) * (2 * π * c) by ring]

end QOU.MassTheory.McSpiritRolenModularResurgence
