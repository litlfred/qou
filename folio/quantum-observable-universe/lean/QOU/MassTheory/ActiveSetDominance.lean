import Mathlib.Data.List.Sort
import Mathlib.Algebra.Order.BigOperators.Group.List
import Mathlib.Tactic
import MathlibExt.ListSorted

/-!
# The active-set bound: `λ ⊵ (3^A)` if and only if `λ` has at most `A` rows

`conj:active-set-trace-concentration` bounds the support of a ground-state nucleus by the
partitions `λ ⊢ 3A` with `K_{λ,(3^A)} > 0`, the constituents of the permutation module
`M^{(3^A)} = Ind_{S_3^A}^{S_{3A}} 1`. By the dominance criterion for Kostka numbers
(`K_{λμ} > 0 ⟺ λ ⊵ μ`, cited), that set is `{λ ⊢ 3A : λ ⊵ (3^A)}`. This file proves the
combinatorial half: for a partition of `3A`,

  `λ ⊵ (3^A)  ⟺  ℓ(λ) ≤ A`,

where `λ ⊵ (3^A)` means `λ₁ + ⋯ + λ_k ≥ 3k` for every `k ≤ A`.

A partition is a list sorted weakly decreasing with positive parts. The proof of `⟸` is the
averaging bound `m · (λ₁ + ⋯ + λ_k) ≥ k · |λ|` for a decreasing list of length `m ≥ k`
(`length_mul_take_sum`): every part among the first `k` is at least every later part.

Axioms: `propext`, `Classical.choice`, `Quot.sound`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.ActiveSetDominance

/-- `l` dominates the rectangle `(c^A)`: its first `k` parts sum to at least `c·k`, `k ≤ A`. -/
def DominatesRect (c A : ℕ) (l : List ℕ) : Prop := ∀ k ≤ A, c * k ≤ (l.take k).sum

/-- For a decreasing list, `|drop k| · Σ take k ≥ |take k| · Σ drop k`. -/
theorem take_drop_bound (l : List ℕ) (hl : l.Sorted (· ≥ ·)) (k : ℕ) :
    (l.take k).length * (l.drop k).sum ≤ (l.drop k).length * (l.take k).sum := by
  have hrel : ∀ x ∈ l.take k, ∀ y ∈ l.drop k, y ≤ x :=
    fun x hx y hy => hl.rel_of_mem_take_of_mem_drop hx hy
  have hD : ∀ x ∈ l.take k, (l.drop k).sum ≤ (l.drop k).length * x := by
    intro x hx
    have := List.sum_le_card_nsmul (l.drop k) x (fun y hy => hrel x hx y hy)
    simpa [smul_eq_mul] using this
  have h1 : (l.take k).length * (l.drop k).sum =
      ((l.take k).map fun _ => (l.drop k).sum).sum := by
    simp [List.sum_replicate, mul_comm]
  have h2 : (l.drop k).length * (l.take k).sum =
      ((l.take k).map fun x => (l.drop k).length * x).sum := by
    rw [List.sum_map_mul_left, List.map_id']
  rw [h1, h2]
  exact List.sum_le_sum (fun x hx => hD x hx)

/-- **Averaging bound**: `m · Σ take k ≥ k · Σ l` for a decreasing list of length `m ≥ k`. -/
theorem length_mul_take_sum (l : List ℕ) (hl : l.Sorted (· ≥ ·)) {k : ℕ} (hk : k ≤ l.length) :
    k * l.sum ≤ l.length * (l.take k).sum := by
  have hb := take_drop_bound l hl k
  have ht : (l.take k).length = k := by simp [List.length_take, hk]
  have hd : (l.drop k).length = l.length - k := by simp
  rw [ht, hd] at hb
  have hs : l.sum = (l.take k).sum + (l.drop k).sum := by
    rw [← List.sum_append, List.take_append_drop]
  rw [hs, mul_add]
  have : l.length * (l.take k).sum = k * (l.take k).sum + (l.length - k) * (l.take k).sum := by
    rw [← add_mul, Nat.add_sub_cancel' hk]
  rw [this]
  omega

/-- **The active-set bound**: a partition of `c·A` dominates `(c^A)` if and only if
it has at most `A` parts. With `c = 3` this is `λ ⊵ (3^A) ⟺ ℓ(λ) ≤ A` for `λ ⊢ 3A`. -/
theorem dominatesRect_iff_length_le (c A : ℕ) (l : List ℕ)
    (hl : l.Sorted (· ≥ ·)) (hpos : ∀ x ∈ l, 0 < x) (hsum : l.sum = c * A) :
    DominatesRect c A l ↔ l.length ≤ A := by
  constructor
  · intro hdom
    by_contra hlen
    push_neg at hlen
    have hA := hdom A le_rfl
    have hs : l.sum = (l.take A).sum + (l.drop A).sum := by
      rw [← List.sum_append, List.take_append_drop]
    have hd0 : (l.drop A).sum = 0 := by omega
    have hne : l.drop A ≠ [] := by
      intro h; have := congrArg List.length h; simp at this; omega
    obtain ⟨y, hy⟩ := List.exists_mem_of_ne_nil _ hne
    have hy0 : 0 < y := hpos y (List.mem_of_mem_drop hy)
    have : y ≤ (l.drop A).sum := List.le_sum_of_mem hy
    omega
  · intro hlen k hk
    by_cases hkl : k ≤ l.length
    · have hav := length_mul_take_sum l hl hkl
      rw [hsum] at hav
      -- `m · T ≥ k · c · A ≥ k · c · m`, so `T ≥ c · k` (or `k = 0`)
      rcases Nat.eq_zero_or_pos k with h0 | hkpos
      · subst h0; simp
      have hm : 0 < l.length := lt_of_lt_of_le hkpos hkl
      have h1 : l.length * (c * k) ≤ l.length * (l.take k).sum := by
        calc l.length * (c * k) = k * (c * l.length) := by ring
          _ ≤ k * (c * A) := by gcongr
          _ ≤ l.length * (l.take k).sum := hav
      exact le_of_mul_le_mul_left h1 hm
    · push_neg at hkl
      rw [List.take_of_length_le hkl.le, hsum]
      exact Nat.mul_le_mul_left c hk

end QOU.MassTheory.ActiveSetDominance
