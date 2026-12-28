import Mathlib.Analysis.Normed.Field.Lemmas
import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Positivity

/-!
# Two commuting recurrences of order `r` have no fast decaying solution

Let `a(m, n)` be a double sequence in a normed group. Suppose that `a(m + r, n)` is bounded by `c + δ(m)`
times the sum of the norms of the `r` values before it, and that `a(m, n)` is bounded in the same way by the
`r` values after it in `n`. If `δ` tends to `0` along the antidiagonal and the `r × r` block at `(−k, k)` is
`o(M⁻ᵏ)` with `M > (1 + c)²`, then the block at `(0, 0)` vanishes. The recurrences are used only for
`0 ≤ m + n < 2 r`.

*Why.* One step back along the antidiagonal multiplies the sum of the norms of the block by at most
`(1 + c + δ)(1 + c + δ')`, which is below `M` for large `k`.

Archimedean step: T3 block_eq_zero_of_recurrence
-/

set_option autoImplicit false

namespace Complex.LatticeRecursion

open Filter Topology Finset

/-- **Two commuting recurrences of order `r` have no solution that decays faster than `(1 + c)^{−2k}` along
the antidiagonal.** -/
theorem block_eq_zero_of_recurrence {E : Type*} [NormedAddCommGroup E] {a : ℤ → ℤ → E} {r : ℕ} {c M : ℝ}
    {δ δ' : ℕ → ℝ} (hM : (1 + c) * (1 + c) < M) (hc : 0 ≤ c) (d0 : ∀ k, 0 ≤ δ k) (d0' : ∀ k, 0 ≤ δ' k)
    (h1 : ∀ (k : ℕ) (j : ℕ), j < r → ‖a (-k - 1 + r) (k + 1 + j)‖ ≤
      (c + δ k) * ∑ i ∈ range r, ‖a (-k - 1 + i) (k + 1 + j)‖)
    (h2 : ∀ (k : ℕ) (i : ℕ), i < r → ‖a (-k + i) k‖ ≤
      (c + δ' k) * ∑ j ∈ range r, ‖a (-k + i) (k + 1 + j)‖)
    (e1 : Tendsto δ atTop (𝓝 0)) (e2 : Tendsto δ' atTop (𝓝 0))
    (lim : ∀ i j : ℕ, i < r → j < r →
      Tendsto (fun k : ℕ => M ^ k * ‖a (-k + i) (k + j)‖) atTop (𝓝 0)) :
    ∀ i j : ℕ, i < r → j < r → a i j = 0 := by
  let s : ℕ → ℝ := fun k => ∑ i ∈ range r, ∑ j ∈ range r, ‖a (-k + i) (k + j)‖
  have s0 : ∀ k, 0 ≤ s k := fun k => sum_nonneg fun _ _ => sum_nonneg fun _ _ => norm_nonneg _
  have back : ∀ k : ℕ, s k ≤ (1 + (c + δ' k)) * ((1 + (c + δ k)) * s (k + 1)) := by
    intro k
    have p1 : 0 ≤ c + δ k := add_nonneg hc (d0 k)
    have p2 : 0 ≤ c + δ' k := add_nonneg hc (d0' k)
    -- the step in `n`
    have A : s k ≤ (1 + (c + δ' k)) * ∑ i ∈ range r, ∑ j ∈ range r, ‖a (-k + i) (k + 1 + j)‖ := by
      rw [mul_sum]
      refine sum_le_sum fun i hi => ?_
      have h := h2 k i (mem_range.1 hi)
      have e := sum_range_succ' (fun j : ℕ => ‖a (-k + i) (k + j)‖) r
      have f := sum_range_succ (fun j : ℕ => ‖a (-k + i) (k + j)‖) r
      have g : ∑ j ∈ range r, ‖a (-k + i) (k + (j + 1 : ℕ))‖ = ∑ j ∈ range r, ‖a (-k + i) (k + 1 + j)‖ :=
        sum_congr rfl fun j _ => by push_cast; rw [add_right_comm, add_assoc]
      have n := norm_nonneg (a (-k + i) (k + r))
      rw [g, f, Nat.cast_zero, add_zero] at e
      linarith
    -- the step in `m`
    have B : ∑ i ∈ range r, ∑ j ∈ range r, ‖a (-k + i) (k + 1 + j)‖ ≤ (1 + (c + δ k)) * s (k + 1) := by
      simp only [s]
      rw [sum_comm, sum_comm (s := range r) (t := range r) (f := fun i j => ‖a (-((k + 1 : ℕ) : ℤ) + i) _‖),
        mul_sum]
      refine sum_le_sum fun j hj => ?_
      have h := h1 k j (mem_range.1 hj)
      have e := sum_range_succ' (fun i : ℕ => ‖a (-k - 1 + i) (k + 1 + j)‖) r
      have f := sum_range_succ (fun i : ℕ => ‖a (-k - 1 + i) (k + 1 + j)‖) r
      have g : ∑ i ∈ range r, ‖a (-k - 1 + (i + 1 : ℕ)) (k + 1 + j)‖ = ∑ i ∈ range r, ‖a (-k + i) (k + 1 + j)‖ :=
        sum_congr rfl fun i _ => by push_cast; congr 2; ring
      have g' : ∑ i ∈ range r, ‖a (-((k + 1 : ℕ) : ℤ) + i) (((k + 1 : ℕ) : ℤ) + j)‖ =
          ∑ i ∈ range r, ‖a (-k - 1 + i) (k + 1 + j)‖ := sum_congr rfl fun i _ => by
        push_cast; congr 2; ring
      have n := norm_nonneg (a (-k - 1 + (0 : ℕ)) (k + 1 + j))
      rw [g, f] at e
      rw [g']
      linarith
    exact A.trans (mul_le_mul_of_nonneg_left B (by linarith))
  have M0 : 0 < M := lt_of_le_of_lt (by positivity) hM
  have big : ∀ᶠ k : ℕ in atTop, s k ≤ M * s (k + 1) := by
    have t : Tendsto (fun k => (1 + (c + δ' k)) * (1 + (c + δ k))) atTop (𝓝 ((1 + (c + 0)) * (1 + (c + 0)))) :=
      ((e2.const_add c).const_add 1).mul ((e1.const_add c).const_add 1)
    filter_upwards [t.eventually (gt_mem_nhds (by simpa using hM))] with k hk
    refine (back k).trans ?_
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right hk.le (s0 _)
  obtain ⟨K, hK⟩ := eventually_atTop.1 big
  have pw : ∀ j, M ^ K * s K ≤ M ^ (K + j) * s (K + j) := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      refine ih.trans ?_
      have := mul_le_mul_of_nonneg_left (hK (K + j) (by omega)) (pow_nonneg M0.le (K + j))
      rw [← add_assoc, pow_succ, mul_assoc]; exact this
  have tl : Tendsto (fun k => M ^ k * s k) atTop (𝓝 0) := by
    have : Tendsto (fun k : ℕ => ∑ i ∈ range r, ∑ j ∈ range r, M ^ k * ‖a (-k + i) (k + j)‖) atTop
        (𝓝 (∑ i ∈ range r, ∑ j ∈ range r, (0 : ℝ))) :=
      tendsto_finset_sum _ fun i hi => tendsto_finset_sum _ fun j hj =>
        lim i j (mem_range.1 hi) (mem_range.1 hj)
    simpa [s, mul_sum] using this
  have sK : s K = 0 := by
    have h : M ^ K * s K ≤ 0 := ge_of_tendsto (tl.comp (tendsto_add_atTop_nat K))
      (Eventually.of_forall fun j => by simpa [add_comm] using pw j)
    exact le_antisymm (nonpos_of_mul_nonpos_right h (pow_pos M0 K)) (s0 K)
  have down : ∀ j ≤ K, s (K - j) = 0 := by
    intro j
    induction j with
    | zero => intro _; exact sK
    | succ j ih =>
      intro hj
      have h := back (K - (j + 1))
      rw [show K - (j + 1) + 1 = K - j by omega, ih (by omega), mul_zero, mul_zero] at h
      exact le_antisymm h (s0 _)
  have z : s 0 = 0 := by simpa using down K le_rfl
  intro i j hi hj
  have h1 := (sum_eq_zero_iff_of_nonneg fun _ _ => sum_nonneg fun _ _ => norm_nonneg _).1 z i (mem_range.2 hi)
  have h2 := (sum_eq_zero_iff_of_nonneg fun _ _ => norm_nonneg _).1 h1 j (mem_range.2 hj)
  simpa using h2

end Complex.LatticeRecursion
