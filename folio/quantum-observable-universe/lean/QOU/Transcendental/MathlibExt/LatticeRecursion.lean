import Mathlib.Analysis.Normed.Field.Lemmas
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Positivity

/-!
# Two commuting three-term recurrences have no fast decaying solution

Let `a(m, n)` satisfy `a(m+1, n) + a(m−1, n) = (2 − ε m) a(m, n)` and the same in `n` with `ε'`. If
`ε(−k) → 0` and `ε'(k) → 0`, and the four values of the block at `(−k, k)` are `o(10⁻ᵏ)`, then the
block at `(0, 0)` vanishes.

*Why.* One step back along the antidiagonal multiplies the sum of the four norms by at most
`(3 + |ε|)(3 + |ε'|)`, which is below `10` for large `k`.

Archimedean step: T3 block_eq_zero
-/

set_option autoImplicit false

namespace Complex.LatticeRecursion

open Filter Topology

theorem block_eq_zero {a : ℤ → ℤ → ℂ} {ε ε' : ℤ → ℂ}
    (h1 : ∀ m n, a (m + 1) n + a (m - 1) n = (2 - ε m) * a m n)
    (h2 : ∀ m n, a m (n + 1) + a m (n - 1) = (2 - ε' n) * a m n)
    (e1 : Tendsto (fun k : ℕ => ε (-k)) atTop (𝓝 0))
    (e2 : Tendsto (fun k : ℕ => ε' k) atTop (𝓝 0))
    (lim : ∀ i j : ℤ, 0 ≤ i → i ≤ 1 → 0 ≤ j → j ≤ 1 →
      Tendsto (fun k : ℕ => (10 : ℂ) ^ k * a (-k + i) (k + j)) atTop (𝓝 0)) :
    a 1 0 = 0 := by
  let s : ℕ → ℝ := fun k => ‖a (-k) k‖ + ‖a (-k) (k + 1)‖ + ‖a (-k + 1) k‖ + ‖a (-k + 1) (k + 1)‖
  -- one step back
  have back : ∀ k : ℕ, s k ≤ (3 + ‖ε (-k)‖) * (3 + ‖ε' (k + 1)‖) * s (k + 1) := by
    intro k
    have r1 : ∀ n, a (-k + 1) n = (2 - ε (-k)) * a (-k) n - a (-k - 1) n := fun n => by
      linear_combination h1 (-k) n
    have r2 : ∀ m, a m k = (2 - ε' (k + 1)) * a m (k + 1) - a m (k + 2) := fun m => by
      have := h2 m (k + 1)
      rw [add_sub_cancel_right, add_assoc, one_add_one_eq_two] at this
      linear_combination this
    have n1 : ∀ n, ‖a (-k + 1) n‖ ≤ (2 + ‖ε (-k)‖) * ‖a (-k) n‖ + ‖a (-k - 1) n‖ := fun n => by
      rw [r1]
      refine (norm_sub_le _ _).trans (add_le_add_right ?_ _)
      rw [norm_mul]
      refine mul_le_mul_of_nonneg_right ((norm_sub_le _ _).trans ?_) (norm_nonneg _)
      simp
    have n2 : ∀ m, ‖a m k‖ ≤ (2 + ‖ε' (k + 1)‖) * ‖a m (k + 1)‖ + ‖a m (k + 2)‖ := fun m => by
      rw [r2]
      refine (norm_sub_le _ _).trans (add_le_add_right ?_ _)
      rw [norm_mul]
      refine mul_le_mul_of_nonneg_right ((norm_sub_le _ _).trans ?_) (norm_nonneg _)
      simp
    have hs : s (k + 1) = ‖a (-k - 1) (k + 1)‖ + ‖a (-k - 1) (k + 2)‖ + ‖a (-k) (k + 1)‖ +
        ‖a (-k) (k + 2)‖ := by
      simp only [s]; push_cast
      rw [show (-((k : ℤ) + 1)) = -k - 1 by ring, show (k : ℤ) + 1 + 1 = k + 2 by ring,
        sub_add_cancel]
    rw [hs]
    show ‖a (-k) k‖ + ‖a (-k) (k + 1)‖ + ‖a (-k + 1) k‖ + ‖a (-k + 1) (k + 1)‖ ≤ _
    have q1 := n1 (k + 1)
    have q2 := n1 (k + 2)
    have q3 := n2 (-k)
    have q4 := n2 (-k + 1)
    have p1 := norm_nonneg (ε (-k))
    have p2 := norm_nonneg (ε' (k + 1))
    generalize ‖ε (-k)‖ = x at *
    generalize ‖ε' (k + 1)‖ = y at *
    have w1 := norm_nonneg (a (-k - 1) (k + 1))
    have w2 := norm_nonneg (a (-k - 1) (k + 2))
    have w3 := norm_nonneg (a (-k) (k + 1))
    have w4 := norm_nonneg (a (-k) (k + 2))
    have q5 := mul_le_mul_of_nonneg_left q1 (by positivity : 0 ≤ 3 + y)
    nlinarith [mul_nonneg p1 w4, mul_nonneg p2 w1, mul_nonneg p2 w2, mul_nonneg p2 w3,
      mul_nonneg p2 w4, mul_nonneg (mul_nonneg p1 p2) w1, mul_nonneg (mul_nonneg p1 p2) w2,
      mul_nonneg (mul_nonneg p1 p2) w4, mul_nonneg p1 w1, mul_nonneg p1 w2,
      mul_nonneg (mul_nonneg p1 p2) w3, mul_nonneg p1 w3]
  have s0 : ∀ k, 0 ≤ s k := fun k => by simp only [s]; positivity
  -- the blocks decay faster than `10⁻ᵏ`
  have ls : Tendsto (fun k : ℕ => 10 ^ k * s k) atTop (𝓝 0) := by
    have g : ∀ i j : ℤ, 0 ≤ i → i ≤ 1 → 0 ≤ j → j ≤ 1 →
        Tendsto (fun k : ℕ => (10 : ℝ) ^ k * ‖a (-k + i) (k + j)‖) atTop (𝓝 0) := by
      intro i j i0 i1 j0 j1
      simpa using (lim i j i0 i1 j0 j1).norm
    have := (((g 0 0 le_rfl zero_le_one le_rfl zero_le_one).add
      (g 0 1 le_rfl zero_le_one zero_le_one le_rfl)).add
      (g 1 0 zero_le_one le_rfl le_rfl zero_le_one)).add
      (g 1 1 zero_le_one le_rfl zero_le_one le_rfl)
    simp only [add_zero] at this
    refine this.congr fun k => ?_
    simp only [s]; ring
  have ev : ∀ᶠ k : ℕ in atTop, (3 + ‖ε (-k)‖) * (3 + ‖ε' (k + 1)‖) < 10 := by
    have t1 : Tendsto (fun k : ℕ => (3 + ‖ε (-k)‖) * (3 + ‖ε' (k + 1)‖)) atTop
        (𝓝 ((3 + ‖(0 : ℂ)‖) * (3 + ‖(0 : ℂ)‖))) := by
      refine (tendsto_const_nhds.add e1.norm).mul (tendsto_const_nhds.add ?_)
      have := (e2.comp (tendsto_add_atTop_nat 1)).norm
      simpa [Function.comp_def] using this
    exact t1.eventually (gt_mem_nhds (by norm_num))
  obtain ⟨K, hK⟩ := eventually_atTop.1 ev
  have mono : ∀ k, K ≤ k → 10 ^ k * s k ≤ 10 ^ (k + 1) * s (k + 1) := by
    intro k hk
    have := (back k).trans (mul_le_mul_of_nonneg_right (hK k hk).le (s0 _))
    have p : (0 : ℝ) ≤ 10 ^ k := by positivity
    calc _ ≤ 10 ^ k * (10 * s (k + 1)) := mul_le_mul_of_nonneg_left this p
      _ = _ := by ring
  have mono' : ∀ j : ℕ, 10 ^ K * s K ≤ 10 ^ (K + j) * s (K + j) := by
    intro j
    induction j with
    | zero => rfl
    | succ j ih => exact ih.trans (mono _ (Nat.le_add_right _ _))
  have zK : s K = 0 := by
    have l1 : Tendsto (fun j : ℕ => 10 ^ (K + j) * s (K + j)) atTop (𝓝 0) := by
      have := ls.comp (tendsto_add_atTop_nat K)
      refine this.congr fun j => ?_
      simp only [Function.comp, add_comm]
    have l2 : 10 ^ K * s K ≤ 0 := ge_of_tendsto' l1 mono'
    have p : (0 : ℝ) < 10 ^ K := by positivity
    exact le_antisymm (nonpos_of_mul_nonpos_right l2 p) (s0 K)
  have down : ∀ k : ℕ, s k = 0 → s 0 = 0 := by
    intro k
    induction k with
    | zero => exact id
    | succ k ih =>
      intro h
      have := back k
      rw [h, mul_zero] at this
      exact ih (le_antisymm this (s0 k))
  have z0 := down K zK
  have : ‖a 1 0‖ ≤ s 0 := by
    simp only [s, Nat.cast_zero, neg_zero, zero_add]
    have w1 := norm_nonneg (a 0 0)
    have w2 := norm_nonneg (a 0 1)
    have w3 := norm_nonneg (a 1 1)
    linarith
  exact norm_le_zero_iff.1 (this.trans z0.le)

end Complex.LatticeRecursion
