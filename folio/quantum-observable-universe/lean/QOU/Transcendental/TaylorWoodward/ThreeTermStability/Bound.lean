/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.ThreeTermStability.SqrtBound

set_option autoImplicit false

/-!
# Stability of an oscillating three-term recurrence: `bound`
-/

namespace MathlibExt.ThreeTerm

variable {a κ x y : ℝ}

variable {a e g : ℕ → ℝ} {η : ℝ}

theorem bound (hκ : κ < 1) {N : ℕ} (ha : ∀ n ≤ N, |a n| ≤ κ)
    (hη : ∀ n < N, |a (n + 1) - a n| ≤ η)
    (he : ∀ n < N, e (n + 2) = 2 * a (n + 1) * e (n + 1) - e n + g n) {n : ℕ} (hn : n ≤ N) :
    √(1 - κ) * |e n| ≤
      (1 + η / (1 - κ)) ^ n * (|e 1| + |e 0| + ∑ i ∈ Finset.range n, |g i|) := by
  have hd : 0 < 1 - κ := by linarith
  have h1 := sqrt_bound hκ ha hη he n hn
  have h2 : √(1 - κ) * |e n| ≤ √(form (a n) (e (n + 1)) (e n)) := by
    rw [← Real.sqrt_sq_eq_abs, ← Real.sqrt_mul hd.le]
    refine Real.sqrt_le_sqrt ((mul_le_mul_of_nonneg_left ?_ hd.le).trans (le_form (ha n hn)))
    nlinarith [sq_nonneg (e (n + 1))]
  have h3 : √(form (a 0) (e 1) (e 0)) ≤ |e 1| + |e 0| := by
    have := sqrt_form_add (ha 0 (Nat.zero_le _)) hκ.le 0 (e 0) (e 1)
    have h4 : form (a 0) 0 (e 0) = e 0 ^ 2 := by unfold form; ring
    rw [h4, Real.sqrt_sq_eq_abs, zero_add] at this
    linarith
  refine h2.trans (h1.trans ?_)
  rcases Nat.eq_zero_or_pos n with rfl | hp
  · simpa using h3
  have hη0 : 0 ≤ η := (abs_nonneg _).trans (hη 0 (by omega))
  have : 0 ≤ η / (1 - κ) := div_nonneg hη0 hd.le
  gcongr

end MathlibExt.ThreeTerm
