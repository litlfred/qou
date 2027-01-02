import QOU.Nuclear.StrandRoutingVertexBound

/-!
# Mergers of strand cycles: every item in one theorem

`strand_merges_every_item` states together, for a permutation of `n` strands with `c` cycles (fixed
points included) and `m = n - c`: the bound `m ≤ 2 w` for a product of `w` vertices and its parity,
the bound by the longest cycle, and `m ≤ n - 1` with equality for one cycle through all strands.
-/

namespace QOU.Nuclear.StrandRoutingVertexBound

open Equiv Equiv.Perm StrandRoutingMergeCount

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- **Mergers of strand cycles.** -/
theorem strand_merges_every_item :
    (∀ σ : Perm α, merges σ = Fintype.card α - cycleCount σ ∧ cycleCount σ ≤ Fintype.card α) ∧
    (∀ w : List (α × α × α),
      merges (w.map fun v => swap v.1 v.2.1 * swap v.2.1 v.2.2).prod ≤ 2 * w.length ∧
      ((∀ v ∈ w, v.1 ≠ v.2.1 ∧ v.2.1 ≠ v.2.2) →
        Even (merges (w.map fun v => swap v.1 v.2.1 * swap v.2.1 v.2.2).prod))) ∧
    (∀ (σ : Perm α) (k : ℕ), 1 ≤ k → (∀ l ∈ σ.cycleType, l ≤ k) →
      k * merges σ ≤ (k - 1) * Fintype.card α) ∧
    (∀ σ : Perm α, σ ^ 2 = 1 → 2 * merges σ ≤ Fintype.card α) ∧
    (1 ≤ Fintype.card α → ∀ σ : Perm α, merges σ ≤ Fintype.card α - 1) ∧
    (∀ σ : Perm α, σ.IsCycle → σ.support = Finset.univ → merges σ = Fintype.card α - 1) ∧
    (∀ n : ℕ, 2 ≤ n → merges (finRotate n) = n - 1) := by
  refine ⟨fun σ => ?_, fun w => ⟨merges_word_le w, fun h => ?_⟩,
    fun σ k _ h => mul_merges_le_card_of_cycle_le h,
    fun σ h => two_mul_merges_le_of_involution (by rw [← sq, h]), fun h σ => ?_, fun σ h hs => ?_,
    fun n hn => ?_⟩
  · have := merges_add_cycleCount σ
    omega
  · refine even_merges_of_vertex_word _ fun v hv => ?_
    obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hv
    exact sign_vertex (h x hx).1 (h x hx).2
  · haveI : Nonempty α := Fintype.card_pos_iff.1 h
    have := merges_add_one_le σ
    omega
  · have h1 := merges_add_cycleCount σ
    have h2 := cycleCount_eq σ
    rw [h.cycleType, hs, Finset.card_univ, Nat.sub_self, add_zero, Multiset.card_singleton] at h2
    omega
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
    exact merges_finRotate k

end QOU.Nuclear.StrandRoutingVertexBound
