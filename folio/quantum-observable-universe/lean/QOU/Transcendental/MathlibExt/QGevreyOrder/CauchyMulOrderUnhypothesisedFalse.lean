import QOU.Transcendental.MathlibExt.QGevreyOrder.IsQGevreyOrderZero

/-!
# `QGevreyOrder`, step 40 of 41: `cauchyMul_order_unhypothesised_false`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 cauchyMul_order_unhypothesised_false
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-- **The unhypothesised convolution law is FALSE** (machine-proved, no `sorry`,
no external witness).  Over `ℝ` with `q = 2`: `a n = 2^{n²}` has order `2`, the
zero sequence has order `0`, their Cauchy product is `0` and so has order `0`,
yet `cauchyEnvelope 2 0 = max 2 0 = 2`.  `order_unique` then gives `0 = 2`.

This is why `cauchyMul_order` carries `NoCancellation`.  Axioms
`[propext, Classical.choice, Quot.sound]`. -/
theorem cauchyMul_order_unhypothesised_false :
    ¬ ∀ (q s t : ℝ) (a b : ℕ → ℝ),
        IsQGevreyOrder q s a → IsQGevreyOrder q t b → 1 < q →
        IsQGevreyOrder q (cauchyEnvelope s t) (cauchyMul a b) := by
  intro h
  have hlog : Real.log 2 ≠ 0 := ne_of_gt (Real.log_pos one_lt_two)
  have ha : IsQGevreyOrder (2 : ℝ) 2 (fun n : ℕ => (2 : ℝ) ^ (n ^ 2)) := by
    unfold IsQGevreyOrder
    refine Tendsto.congr' ?_ (tendsto_const_nhds (x := (2 : ℝ)))
    filter_upwards [eventually_ge_atTop 1] with n hn
    have hn0 : ((n : ℝ)) ^ 2 ≠ 0 := by
      have : (0 : ℝ) < (n : ℝ) := by exact_mod_cast hn
      positivity
    show (2 : ℝ) = 2 * logb 2 ‖(2 : ℝ) ^ (n ^ 2)‖ / (n : ℝ) ^ 2
    rw [Real.norm_of_nonneg (by positivity)]
    unfold logb
    rw [Real.log_pow]
    push_cast
    field_simp
  have hb : IsQGevreyOrder (2 : ℝ) 0 (fun _ : ℕ => (0 : ℝ)) := isQGevreyOrder_zero (K := ℝ) 2
  have hE : cauchyEnvelope 2 0 = 2 := by norm_num [cauchyEnvelope]
  have hprod : cauchyMul (fun n : ℕ => (2 : ℝ) ^ (n ^ 2)) (fun _ : ℕ => (0 : ℝ))
      = fun _ : ℕ => (0 : ℝ) := by
    funext n; simp [cauchyMul]
  have hc := h 2 2 0 _ _ ha hb one_lt_two
  rw [hE, hprod] at hc
  have : (2 : ℝ) = 0 := order_unique hc (isQGevreyOrder_zero (K := ℝ) 2)
  norm_num at this

end QGevreyOrder
