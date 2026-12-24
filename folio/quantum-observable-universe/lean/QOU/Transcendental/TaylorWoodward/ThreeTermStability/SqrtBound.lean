/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.ThreeTermStability.SqrtFormChange

set_option autoImplicit false

/-!
# Stability of an oscillating three-term recurrence: `sqrt_bound`
-/

namespace MathlibExt.ThreeTerm

variable {a κ x y : ℝ}

variable {a e g : ℕ → ℝ} {η : ℝ}

/-- **Stability**: `e` is bounded by its first two values and the sum of the `g n`. -/
theorem sqrt_bound (hκ : κ < 1) {N : ℕ} (ha : ∀ n ≤ N, |a n| ≤ κ)
    (hη : ∀ n < N, |a (n + 1) - a n| ≤ η)
    (he : ∀ n < N, e (n + 2) = 2 * a (n + 1) * e (n + 1) - e n + g n) :
    ∀ n ≤ N, √(form (a n) (e (n + 1)) (e n)) ≤
      (1 + η / (1 - κ)) ^ n * (√(form (a 0) (e 1) (e 0)) + ∑ i ∈ Finset.range n, |g i|) := by
  intro n
  induction n with
  | zero => intro _; simp
  | succ n ih =>
    intro hn
    have hn' : n < N := hn
    have ih := ih hn'.le
    have hη0 : 0 ≤ η := (abs_nonneg _).trans (hη n hn')
    have hc : 1 ≤ 1 + η / (1 - κ) := by
      have := div_nonneg hη0 (show 0 ≤ 1 - κ by linarith); linarith
    have h1 := sqrt_form_add (ha (n + 1) hn) hκ.le (2 * a (n + 1) * e (n + 1) - e n) (e (n + 1)) (g n)
    rw [form_step, ← he n hn'] at h1
    have h2 := sqrt_form_change (x := e (n + 1)) (y := e n) (ha n hn'.le) hκ (hη n hn')
    calc _ ≤ (1 + η / (1 - κ)) * √(form (a n) (e (n + 1)) (e n)) + |g n| := by linarith
      _ ≤ (1 + η / (1 - κ)) * ((1 + η / (1 - κ)) ^ n *
            (√(form (a 0) (e 1) (e 0)) + ∑ i ∈ Finset.range n, |g i|)) +
            (1 + η / (1 - κ)) ^ (n + 1) * |g n| := by
          gcongr
          exact le_mul_of_one_le_left (abs_nonneg _) (one_le_pow₀ hc)
      _ = _ := by rw [Finset.sum_range_succ]; ring

end MathlibExt.ThreeTerm
