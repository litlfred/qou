import QOU.Transcendental.MathlibExt.QGevreyOrder.TendstoTerm

/-!
# `QGevreyOrder`, step 36 of 41: `term_coeff_le`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 term_coeff_le
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

section Positive

/-- Monotonicity of `log_q` transports "the sum dominates the term" to the
leading coefficients. -/
theorem term_coeff_le {q : ℝ} {a b : ℕ → ℝ} (hq : 1 < q)
    (ha0 : ∀ n, 0 < a n) (hb0 : ∀ n, 0 < b n)
    {k : ℕ → ℕ} (hk : ∀ n, k n ≤ n) (n : ℕ) :
    2 * logb q (a (k n) * b (n - k n)) / (n : ℝ) ^ 2
      ≤ 2 * logb q (cauchyMul a b n) / (n : ℝ) ^ 2 := by
  have h := logb_le_logb hq (mul_pos (ha0 (k n)) (hb0 (n - k n)))
    (term_le_cauchyMul ha0 hb0 (hk n))
  exact div_le_div_of_nonneg_right (by linarith) (sq_nonneg _)
end Positive

end QGevreyOrder
