import QOU.Transcendental.MathlibExt.EisensteinHalf.Reflect.LamEq

/-!
# The jump of the double series: `summable_sigma_exp`

A step of `Reflect`.

Archimedean step: T2 summable_sigma_exp
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

theorem summable_sigma_exp {t : ℂ} (ht : 0 < t.re) :
    Summable fun n : ℕ => (ArithmeticFunction.sigma 0 n : ℝ) * ‖exp (-(n * t))‖ := by
  have h1 := summable_pow_mul_geometric_of_norm_lt_one 1 (r := Real.exp (-t.re))
    (by rw [Real.norm_of_nonneg (Real.exp_pos _).le]; exact Real.exp_lt_one_iff.2 (by linarith))
  refine Summable.of_nonneg_of_le (fun n => by positivity) (fun n => ?_) h1
  have e : ‖exp (-(n * t))‖ = Real.exp (-t.re) ^ n := by
    rw [norm_exp, ← Real.exp_nat_mul]; simp
  rw [e, pow_one, ArithmeticFunction.sigma_zero_apply]
  gcongr
  exact_mod_cast Nat.card_divisors_le_self n

end MathlibExt.EisensteinHalf
