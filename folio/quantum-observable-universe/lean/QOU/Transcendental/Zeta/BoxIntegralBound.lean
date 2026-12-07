import QOU.Transcendental.Zeta.SondowIdentity

/-!
# The box integral is at most its value at the corner

Archimedean step: T3 QOU.Transcendental.Zeta.BoxIntegralBound.norm_boxIntegral_le

For `x > 0` and `Re c ≤ 0`, `‖B_k(c, x)‖ ≤ x^{Re c}`, where
`B_k(c, x) = ∫_{[0,1]^k} (x + t_1 + ⋯ + t_k)^c dt`
(`QOU.Transcendental.Zeta.SondowIdentity.boxIntegral`): the integrand has norm
`(x + Σ t)^{Re c} ≤ x^{Re c}` and the box has volume `1`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.BoxIntegralBound

open QOU.Transcendental.Zeta.SondowIdentity

/-- **The corner bound.** For `x > 0` and `Re c ≤ 0`, `‖B_k(c, x)‖ ≤ x^{Re c}`. -/
theorem norm_boxIntegral_le (k : ℕ) {c : ℂ} (hc : c.re ≤ 0) {x : ℝ} (hx : 0 < x) :
    ‖boxIntegral k c x‖ ≤ Real.rpow x c.re := by
  show _ ≤ x ^ c.re
  induction k generalizing x with
  | zero => rw [boxIntegral, Complex.norm_cpow_eq_rpow_re_of_pos hx]
  | succ k ih =>
    rw [boxIntegral]
    refine (intervalIntegral.norm_integral_le_of_norm_le_const fun t ht => ?_).trans
      (le_of_eq (by rw [sub_zero, abs_one, mul_one]))
    rw [Set.uIoc_of_le zero_le_one] at ht
    exact (ih (by linarith [ht.1])).trans
      (Real.rpow_le_rpow_of_nonpos hx (by linarith [ht.1]) hc)

end QOU.Transcendental.Zeta.BoxIntegralBound
