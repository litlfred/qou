import QOU.Transcendental.MathlibExt.QGevreyOrder.CauchyMulOrderUnhypothesisedFalse

/-!
# `QGevreyOrder`, step 41 of 41: `cauchyMul_order_noCancellation_insufficient`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 cauchyMul_order_noCancellation_insufficient
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-- **`NoCancellation` alone does NOT rescue the convolution law** (machine-proved,
no `sorry`, no external witness).  Adding `hnc : NoCancellation a b` to the
hypothesis-free `cauchyMul_order_unhypothesised_false` does **not** make the law
true — the same `b ≡ 0` witness satisfies `NoCancellation` *vacuously*.  Over `ℝ`
with `q = 2`: `a n = 2^{n²}` (order `2`), `b ≡ 0` (order `0`); then `a ⋆ b = 0`, so
`c·‖a_k‖·‖b_{n-k}‖ = c·‖a_k‖·0 = 0 ≤ 0 = ‖(a⋆b)_n‖` — `NoCancellation` holds — yet
`a ⋆ b = 0` has order `0` while `cauchyEnvelope 2 0 = max 2 0 = 2`.  `order_unique`
gives `0 = 2`.

This is why the fixed `cauchyMul_order` carries the **everywhere-nonzero**
hypotheses `∀ n, a n ≠ 0` / `∀ n, b n ≠ 0` in addition to `hnc`: non-cancellation
bounds the *product's* norm below by its summands, but is vacuous when a *factor*
vanishes, so it cannot by itself force the `≥` half.  Axioms
`[propext, Classical.choice, Quot.sound]`. -/
theorem cauchyMul_order_noCancellation_insufficient :
    ¬ ∀ (q s t : ℝ) (a b : ℕ → ℝ),
        IsQGevreyOrder q s a → IsQGevreyOrder q t b → 1 < q → NoCancellation a b →
        IsQGevreyOrder q (cauchyEnvelope s t) (cauchyMul a b) := by
  intro h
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
  have hprod : cauchyMul (fun n : ℕ => (2 : ℝ) ^ (n ^ 2)) (fun _ : ℕ => (0 : ℝ))
      = fun _ : ℕ => (0 : ℝ) := by
    funext n; simp [cauchyMul]
  -- `NoCancellation` holds VACUOUSLY: the product is `0`, so every summand-bound is `≤ 0`.
  have hnc : NoCancellation (fun n : ℕ => (2 : ℝ) ^ (n ^ 2)) (fun _ : ℕ => (0 : ℝ)) := by
    refine ⟨1, one_pos, ?_⟩
    filter_upwards with n
    intro k _
    rw [hprod]
    simp
  have hE : cauchyEnvelope 2 0 = 2 := by norm_num [cauchyEnvelope]
  have hc := h 2 2 0 _ _ ha hb one_lt_two hnc
  rw [hE, hprod] at hc
  have : (2 : ℝ) = 0 := order_unique hc (isQGevreyOrder_zero (K := ℝ) 2)
  norm_num at this

end QGevreyOrder
