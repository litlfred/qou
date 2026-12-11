/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.GroupTheory.Perm.Fin

/-!
# Strand routing: pair exchanges reach at most half the merge ceiling

Pure finite-permutation combinatorics (Mathlib only, no `ℝ`, no empirical input).

Close `A` baryon density webs `ρ_B ∈ End(V^⊗3)` into one web. Every outgoing strand end is
joined to some incoming strand end, so a closed routing of the `n = 3A` strands is a permutation
`σ` of the strands. The classical log law (`ClassicalLogBindingCycleCount`, PR #9467) prices
binding as `E₀ ln 2` per *merge*, where the merge count is `n − (number of cycles of σ)`. For
classically trivial nucleon words the free nucleus has `n` cycles.

`merges σ := |supp σ| − #(nontrivial cycles)` is that number (fixed points are one-strand cycles).

* `merges_eq_card_add_excess`: `merges σ = #(nontrivial cycles) + Σ_cycles (ℓ − 2)`.
  A two-cycle (one strand of nucleon `i` exchanged with one strand of nucleon `j`, the
  "conjugate strand pair" bond of production) gives exactly one merge. The excess
  `Σ (ℓ − 2)` comes only from cycles of length `ℓ ≥ 3`: routings that run through three or more
  strands before closing. This is the many-body part.
* `two_mul_merges_le_of_involution`: if every cycle is a two-cycle (`σ² = 1`, the strand-pair
  rule), then `2 · merges σ ≤ n`. With `n = 3A` this is the `3A/2` budget of
  `StrandPairCapHalfBudget`.
* `merges_add_one_le`: every routing has `merges σ + 1 ≤ n` (for `n ≥ 1`), and
  `merges_finRotate` shows `n − 1` is attained by one long cycle.

* `even_merges_of_vertex_word`: a bond word is a product of vertices `V(s) = (s s+1)(s+1 s+2)`,
  each even, so it merges an even number of times (`sign σ = (−1)^merges σ`). Above the pair
  bound `6` at `A = 4` the next count is therefore `8`.
* `mul_merges_le_of_cycle_le`: if every cycle has length at most `k`, then
  `k · merges σ ≤ (k − 1) · |supp σ|`. Pair exchanges reach `1/2` of the strands, three-strand
  cycles `2/3`, and only unbounded cycles approach the ceiling `n − 1`.

So the strand-pair rule can reach at most half the classical merge ceiling, and everything above
that half is carried by cycles of length at least three. This does **not** say which routings
the nucleus uses at `q₀` (measured light-nucleus bond words stay within the pair bound, see the
audit), and it does not instantiate `BondUsesOneFundamentalPort`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.StrandRoutingMergeCount

open Equiv Equiv.Perm

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- Merge count of a strand routing: strands moved minus nontrivial cycles, i.e.
`n − (number of cycles, fixed points included)`. -/
def merges (σ : Perm α) : ℕ :=
  σ.support.card - σ.cycleType.card

/-- Every nontrivial cycle has length at least two. -/
theorem two_mul_card_cycleType_le (σ : Perm α) :
    2 * σ.cycleType.card ≤ σ.support.card := by
  rw [← sum_cycleType, mul_comm, ← smul_eq_mul]
  exact Multiset.card_nsmul_le_sum (fun k hk => two_le_of_mem_cycleType hk)

/-- `Σ_cycles (ℓ − 2) + 2 · #cycles = |supp σ|`. -/
theorem sum_excess_add_two_mul_card (σ : Perm α) :
    (σ.cycleType.map (fun k => k - 2)).sum + 2 * σ.cycleType.card = σ.support.card := by
  rw [← sum_cycleType]
  have h : σ.cycleType.map (fun k => k - 2 + 2) = σ.cycleType.map id := by
    refine Multiset.map_congr rfl (fun k hk => ?_)
    have := two_le_of_mem_cycleType hk
    simp only [id]; omega
  have h2 : (σ.cycleType.map (fun k => k - 2 + 2)).sum =
      (σ.cycleType.map (fun k => k - 2)).sum + (σ.cycleType.map (fun _ => 2)).sum :=
    Multiset.sum_map_add
  rw [Multiset.map_id] at h
  rw [h] at h2
  rw [h2, Multiset.map_const', Multiset.sum_replicate, smul_eq_mul, mul_comm]

/-- **Merge decomposition.** `merges σ = #(nontrivial cycles) + Σ_cycles (ℓ − 2)`: each cycle
gives one merge as a pair exchange would, and a cycle of length `ℓ` gives `ℓ − 2` more. -/
theorem merges_eq_card_add_excess (σ : Perm α) :
    merges σ = σ.cycleType.card + (σ.cycleType.map (fun k => k - 2)).sum := by
  unfold merges
  have := sum_excess_add_two_mul_card σ
  omega

/-- The excess over the pair rate vanishes iff every nontrivial cycle is a two-cycle. -/
theorem excess_eq_zero_iff (σ : Perm α) :
    (σ.cycleType.map (fun k => k - 2)).sum = 0 ↔ ∀ k ∈ σ.cycleType, k = 2 := by
  rw [Multiset.sum_eq_zero_iff]
  constructor
  · intro h k hk
    have h0 := h (k - 2) (Multiset.mem_map_of_mem _ hk)
    have := two_le_of_mem_cycleType hk
    omega
  · intro h x hx
    obtain ⟨k, hk, rfl⟩ := Multiset.mem_map.mp hx
    simp [h k hk]

/-- In an involution every nontrivial cycle is a two-cycle. -/
theorem mem_cycleType_of_involution {σ : Perm α} (hσ : σ * σ = 1) {k : ℕ}
    (hk : k ∈ σ.cycleType) : k = 2 := by
  have hdvd : k ∣ 2 := by
    refine (dvd_of_mem_cycleType hk).trans (orderOf_dvd_of_pow_eq_one ?_)
    rw [sq]; exact hσ
  have h2 := two_le_of_mem_cycleType hk
  have := Nat.le_of_dvd (by norm_num) hdvd
  omega

/-- For a pair-exchange routing the merge count is the number of exchanges. -/
theorem merges_eq_card_of_involution {σ : Perm α} (hσ : σ * σ = 1) :
    merges σ = σ.cycleType.card := by
  rw [merges_eq_card_add_excess,
    (excess_eq_zero_iff σ).mpr (fun k hk => mem_cycleType_of_involution hσ hk)]
  rfl

/-- **Pair-exchange bound.** If every cycle is a two-cycle (`σ² = 1`, the strand-pair bond
rule) then `2 · merges σ = |supp σ| ≤ n`. -/
theorem two_mul_merges_of_involution {σ : Perm α} (hσ : σ * σ = 1) :
    2 * merges σ = σ.support.card := by
  have h := sum_excess_add_two_mul_card σ
  rw [(excess_eq_zero_iff σ).mpr (fun k hk => mem_cycleType_of_involution hσ hk), zero_add] at h
  rw [merges_eq_card_of_involution hσ, h]

theorem two_mul_merges_le_of_involution {σ : Perm α} (hσ : σ * σ = 1) :
    2 * merges σ ≤ Fintype.card α := by
  rw [two_mul_merges_of_involution hσ]
  exact Finset.card_le_univ _

/-- **Merge ceiling.** Every routing merges at most `n − 1` times. -/
theorem merges_add_one_le [Nonempty α] (σ : Perm α) :
    merges σ + 1 ≤ Fintype.card α := by
  unfold merges
  by_cases h : σ = 1
  · subst h; simpa using Nat.succ_le_of_lt (Fintype.card_pos : 0 < Fintype.card α)
  · have hc : 0 < σ.cycleType.card := by
      rw [Multiset.card_pos]; intro h0; exact h (cycleType_eq_zero.mp h0)
    have := Finset.card_le_univ σ.support
    have := two_mul_card_cycleType_le σ
    omega

/-- The ceiling is attained: one long cycle through all `n + 2` strands merges `n + 1` times. -/
theorem merges_finRotate (n : ℕ) : merges (finRotate (n + 2)) = n + 1 := by
  unfold merges
  rw [cycleType_finRotate, support_finRotate]
  simp

/-- **Half the ceiling.** With `n = 3A` strands (`A ≥ 1`), pair-exchange routings give at most
`3A/2` merges, while some routing gives `3A − 1`. The gap `3A − 1 − ⌊3A/2⌋` is carried only by
cycles of length `≥ 3` (`merges_eq_card_add_excess`). -/
theorem pair_rule_half_of_ceiling (A : ℕ) (hA : 1 ≤ A) :
    (∀ σ : Perm (Fin (3 * A)), σ * σ = 1 → 2 * merges σ ≤ 3 * A) ∧
      ∃ σ : Perm (Fin (3 * A)), merges σ = 3 * A - 1 := by
  refine ⟨fun σ hσ => by simpa using two_mul_merges_le_of_involution hσ, ?_⟩
  obtain ⟨m, hm⟩ : ∃ m, 3 * A = m + 2 := ⟨3 * A - 2, by omega⟩
  refine ⟨hm ▸ finRotate (m + 2), ?_⟩
  have key : ∀ (k : ℕ) (e : k = m + 2),
      merges (e ▸ finRotate (m + 2) : Perm (Fin k)) = k - 1 := by
    intro k e; subst e; rw [merges_finRotate]; omega
  exact key _ hm

/-! ## Parity and the `k`-body rate -/

/-- `merges σ` is the sum of `ℓ − 1` over the nontrivial cycles. -/
theorem merges_eq_sum_pred (σ : Perm α) :
    merges σ = (σ.cycleType.map (fun k => k - 1)).sum := by
  have h : (σ.cycleType.map (fun k => k - 1 + 1)).sum =
      (σ.cycleType.map (fun k => k - 1)).sum + (σ.cycleType.map (fun _ => 1)).sum :=
    Multiset.sum_map_add
  have h1 : σ.cycleType.map (fun k => k - 1 + 1) = σ.cycleType.map id := by
    refine Multiset.map_congr rfl (fun k hk => ?_)
    have := two_le_of_mem_cycleType hk
    simp only [id]; omega
  rw [h1, Multiset.map_id, sum_cycleType, Multiset.map_const', Multiset.sum_replicate,
    smul_eq_mul, mul_one] at h
  unfold merges
  omega

/-- **Parity.** The sign of a routing is `(−1)^merges`. -/
theorem sign_eq_neg_one_pow_merges (σ : Perm α) : sign σ = (-1) ^ merges σ := by
  rw [sign_of_cycleType, sum_cycleType]
  have hle := two_mul_card_cycleType_le σ
  have : σ.support.card + σ.cycleType.card = merges σ + 2 * σ.cycleType.card := by
    unfold merges; omega
  rw [this, pow_add, pow_mul]
  simp

/-- An even routing merges an even number of times. -/
theorem even_merges_of_sign_eq_one {σ : Perm α} (h : sign σ = 1) : Even (merges σ) := by
  rw [sign_eq_neg_one_pow_merges] at h
  rcases Nat.even_or_odd (merges σ) with he | ho
  · exact he
  · rw [ho.neg_one_pow] at h; exact absurd h (by decide)

/-- The bond vertex `V(s) = σ_s σ_{s+1}^{-1}` acts on strands as `(a b)(b c)`. -/
def vertex (a b c : α) : Perm α := swap a b * swap b c

theorem sign_vertex {a b c : α} (hab : a ≠ b) (hbc : b ≠ c) : sign (vertex a b c) = 1 := by
  simp [vertex, sign_swap hab, sign_swap hbc]

/-- **Every bond word merges an even number of times.** A product of vertices `V(s)` is even. -/
theorem even_merges_of_vertex_word (w : List (Perm α)) (hw : ∀ v ∈ w, sign v = 1) :
    Even (merges w.prod) := by
  apply even_merges_of_sign_eq_one
  induction w with
  | nil => simp
  | cons v w ih =>
    rw [List.prod_cons, map_mul, hw v (by simp), ih (fun u hu => hw u (by simp [hu])), one_mul]

/-- **`k`-body rate.** If every cycle has length at most `k`, then
`k · merges σ ≤ (k − 1) · |supp σ|`. Pair exchanges (`k = 2`) reach half the strands moved,
three-strand cycles (`k = 3`) two thirds, and only unbounded cycles approach the ceiling. -/
theorem mul_merges_le_of_cycle_le {σ : Perm α} {k : ℕ} (h : ∀ ℓ ∈ σ.cycleType, ℓ ≤ k) :
    k * merges σ ≤ (k - 1) * σ.support.card := by
  rw [merges_eq_sum_pred, ← sum_cycleType, ← Multiset.sum_map_mul_left]
  conv_rhs => rw [← Multiset.map_id σ.cycleType, ← Multiset.sum_map_mul_left]
  refine Multiset.sum_map_le_sum_map _ _ (fun ℓ hℓ => ?_)
  have h2 := two_le_of_mem_cycleType hℓ
  have hk := h ℓ hℓ
  obtain ⟨m, rfl⟩ : ∃ m, ℓ = m + 1 := ⟨ℓ - 1, by omega⟩
  obtain ⟨d, rfl⟩ : ∃ d, k = m + 1 + d := ⟨k - (m + 1), by omega⟩
  simp only [id, Nat.add_sub_cancel]
  rw [show m + 1 + d - 1 = m + d by omega]
  have e : (m + d) * (m + 1) = (m + 1 + d) * m + d := by ring
  omega

theorem mul_merges_le_card_of_cycle_le {σ : Perm α} {k : ℕ} (h : ∀ ℓ ∈ σ.cycleType, ℓ ≤ k) :
    k * merges σ ≤ (k - 1) * Fintype.card α :=
  (mul_merges_le_of_cycle_le h).trans (Nat.mul_le_mul_left _ (Finset.card_le_univ _))

end QOU.Nuclear.StrandRoutingMergeCount
