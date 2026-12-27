import QOU.Transcendental.MathlibExt.EisensteinHalf.Reflect.SummableSigmaExp

/-!
# The jump of the double series

The two values `τ` at `±a + ij` are summed over `j`. Their difference is a Lambert term, by the
partial fractions of `coth`, so the double series jumps by the divisor series.

Archimedean step: T2 hasSum_lam
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

theorem hasSum_lam {t : ℂ} (ht : 0 < t.re) :
    HasSum (fun j : ℕ => 1 / (exp ((j + 1) * t) - 1)) (lam t) := by
  rw [lam_eq]
  refine (hasSum_divisor (summable_sigma_exp ht)).prod_fiberwise fun j => ?_
  have h0 : ‖exp (-((j + 1) * t))‖ < 1 := by
    rw [norm_exp, Real.exp_lt_one_iff]
    have : (-((j + 1) * t) : ℂ).re = -((j + 1) * t.re) := by simp
    rw [this]; have : 0 < ((j : ℝ) + 1) * t.re := by positivity
    linarith
  have h1 := (hasSum_geometric_of_norm_lt_one h0).mul_left (exp (-((j + 1) * t)))
  have h2 : exp (-((j + 1) * t)) * (1 - exp (-((j + 1) * t)))⁻¹ = 1 / (exp ((j + 1) * t) - 1) := by
    have h3 : 1 - exp (-((j + 1) * t)) ≠ 0 := sub_ne_zero.2 fun h => by
      rw [← h, norm_one] at h0; exact lt_irrefl _ h0
    rw [exp_neg] at h3 ⊢
    have h4 := exp_ne_zero ((j + 1) * t)
    have h5 : exp ((j + 1) * t) - 1 ≠ 0 := fun h => h3 (by rw [sub_eq_zero.1 h, inv_one, sub_self])
    field_simp
  rw [h2] at h1
  refine h1.congr_fun fun k => ?_
  rw [← exp_nat_mul, ← exp_add]; congr 1; push_cast; ring

end MathlibExt.EisensteinHalf
