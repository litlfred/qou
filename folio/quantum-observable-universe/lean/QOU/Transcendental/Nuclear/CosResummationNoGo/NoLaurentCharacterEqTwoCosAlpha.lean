import QOU.Transcendental.Nuclear.CosResummationNoGo.NoRationalEqTwoCosAlpha

/-!
# `CosResummationNoGo`, step 6 of 7: `no_laurent_character_eq_two_cos_alpha`

Split from `QOU.Transcendental.Nuclear.CosResummationNoGo` so that each module carries one archimedean step
(per-theorem strangler, bean qou-pdix). The overview is in the root file, which holds
step 7 and imports this chain. Names and namespaces are unchanged.

Archimedean step: T3 no_laurent_character_eq_two_cos_alpha
-/

namespace QOU.Transcendental.CosResummationNoGo

open Polynomial Real

/-- **No Laurent character takes the value `2 cos α`.** Let a linear form on `ι`-coordinates have
coefficients `q⁻ᴺ c_i(q)` with real polynomials `c_i`, and let an element have coordinates
`a_i(q) / r(q)` with real polynomials `a_i`, `r ≠ 0`. Then the form's value on the element is not
`2 cos α(q)` for all `q > 0` with `r(q) ≠ 0`. -/
theorem no_laurent_character_eq_two_cos_alpha {ι : Type*} [Fintype ι] (c a : ι → ℝ[X]) (N : ℕ)
    {r : ℝ[X]} (hr : r ≠ 0)
    (h : ∀ q, 0 < q → r.eval q ≠ 0 →
      ∑ i, q⁻¹ ^ N * (c i).eval q * ((a i).eval q / r.eval q) = 2 * Real.cos (alpha q)) :
    False := by
  refine no_rational_eq_two_cos_alpha (p := ∑ i, c i * a i) (r := X ^ N * r)
    (mul_ne_zero (pow_ne_zero _ X_ne_zero) hr) fun q hq hrq => ?_
  have hr0 : r.eval q ≠ 0 := by
    intro h0; apply hrq; simp [h0]
  have hq0 : q ≠ 0 := ne_of_gt hq
  have := h q hq hr0
  rw [eval_finset_sum, eval_mul, eval_pow, eval_X, ← this, Finset.sum_mul]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [eval_mul]
  field_simp
  rw [one_div_pow, mul_assoc, one_div_mul_cancel (pow_ne_zero _ hq0), mul_one]

end QOU.Transcendental.CosResummationNoGo
