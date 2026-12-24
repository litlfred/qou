/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.CycleCountSwap
import MathlibExt.MapGenusNonneg

/-!
# The length of a product of two permutations that share few moved points

Let `|π| = |D| - c(π)` be the least number of transpositions with product `π`, where `c` counts
cycles, fixed points included. Then `|σ| + |τ| - 2 (j - 1) ≤ |σ τ| ≤ |σ| + |τ|` when `σ` and `τ`
have `j ≥ 1` common moved points, and `|σ τ| = |σ| + |τ|` when they have none.
-/

set_option autoImplicit false

namespace MathlibExt.PermutationLengthOverlap

open Equiv Equiv.Perm CombinatorialMapEuler CycleCountSwap

variable {D : Type*} [Fintype D] [DecidableEq D]

/-- Multiplying by a transposition changes the number of cycles by one, up or down. -/
theorem numCycles_mul_swap_le (π : Perm D) {a b : D} (hab : a ≠ b) :
    numCycles (π * swap a b) ≤ numCycles π + 1 ∧ numCycles π ≤ numCycles (π * swap a b) + 1 := by
  by_cases h : π.SameCycle a b
  · have := numCycles_mul_swap_of_sameCycle π hab h
    omega
  · have := numCycles_mul_swap_of_not_sameCycle π h
    omega

/-- A moved point `a` of `τ` can be split off by a transposition. -/
theorem exists_split {τ : Perm D} {a : D} (ha : a ∈ τ.support) :
    ∃ (τ' : Perm D) (b : D), a ≠ b ∧ τ = τ' * swap a b ∧ numCycles τ' = numCycles τ + 1 ∧
      τ' a = a ∧ τ'.support ⊆ τ.support.erase a := by
  have hab : a ≠ τ⁻¹ a := fun h => mem_support.1 ha (by
    conv_lhs => rw [h]
    simp)
  have hfix : (τ * swap a (τ⁻¹ a)) a = a := by simp
  refine ⟨τ * swap a (τ⁻¹ a), τ⁻¹ a, hab, by rw [mul_assoc, swap_mul_self, mul_one],
    numCycles_mul_swap_of_sameCycle τ hab ⟨-1, by simp⟩, hfix, fun x hx => ?_⟩
  have hxa : x ≠ a := by rintro rfl; exact mem_support.1 hx hfix
  refine Finset.mem_erase.2 ⟨hxa, mem_support.2 fun h => mem_support.1 hx ?_⟩
  by_cases hxb : x = τ⁻¹ a
  · exfalso
    apply hxa
    rw [← h, hxb]; simp
  · rw [mul_apply, swap_apply_of_ne_of_ne hxa hxb, h]

/-- **Upper and lower bound.** With `j` common moved points, the number of cycles of `σ τ` differs
from `c(σ) + c(τ) - |D|` by at most `2 (j - 1)`, and is never smaller. -/
theorem numCycles_mul_bounds (σ : Perm D) (N : ℕ) : ∀ τ : Perm D, τ.support.card ≤ N →
    numCycles (σ * τ) + Fintype.card D ≤
        numCycles σ + numCycles τ + 2 * ((σ.support ∩ τ.support).card - 1) ∧
      numCycles σ + numCycles τ ≤ numCycles (σ * τ) + Fintype.card D := by
  induction N with
  | zero =>
    intro τ h
    have h1 : τ = 1 := by
      rw [← support_eq_empty_iff]; exact Finset.card_eq_zero.1 (Nat.le_zero.1 h)
    subst h1
    rw [mul_one, MapGenusNonneg.numCycles_one]
    omega
  | succ N ih =>
    intro τ h
    by_cases h1 : τ = 1
    · subst h1
      rw [mul_one, MapGenusNonneg.numCycles_one]
      omega
    have hne : τ.support.Nonempty := by
      rw [Finset.nonempty_iff_ne_empty]; exact fun h => h1 (support_eq_empty_iff.1 h)
    by_cases hsub : τ.support ⊆ σ.support
    · obtain ⟨a, ha⟩ := hne
      obtain ⟨τ', b, hab, hτ, hc, -, hs⟩ := exists_split ha
      have hcard : τ'.support.card + 1 ≤ τ.support.card := by
        have := Finset.card_le_card hs
        rw [Finset.card_erase_of_mem ha] at this
        have := Finset.card_pos.2 ⟨a, ha⟩
        omega
      have hi := ih τ' (by omega)
      have h2 : (σ.support ∩ τ.support).card = τ.support.card := by
        rw [Finset.inter_eq_right.2 hsub]
      have h3 : (σ.support ∩ τ'.support).card ≤ τ'.support.card :=
        Finset.card_le_card Finset.inter_subset_right
      have h4 := two_le_card_support_of_ne_one h1
      have h5 := numCycles_mul_swap_le (σ * τ') hab
      rw [mul_assoc, ← hτ] at h5
      omega
    · obtain ⟨a, ha, haσ⟩ := Finset.not_subset.1 hsub
      obtain ⟨τ', b, hab, hτ, hc, hfix, hs⟩ := exists_split ha
      have hcard : τ'.support.card + 1 ≤ τ.support.card := by
        have := Finset.card_le_card hs
        rw [Finset.card_erase_of_mem ha] at this
        have := Finset.card_pos.2 ⟨a, ha⟩
        omega
      have hi := ih τ' (by omega)
      have h3 : (σ.support ∩ τ'.support).card ≤ (σ.support ∩ τ.support).card :=
        Finset.card_le_card (Finset.inter_subset_inter_left
          (hs.trans (Finset.erase_subset _ _)))
      have h5 : ¬ (σ * τ').SameCycle a b := fun h => hab <| h.eq_of_left <| by
        rw [Function.IsFixedPt, mul_apply, hfix]; exact notMem_support.1 haσ
      have h6 := numCycles_mul_swap_of_not_sameCycle (σ * τ') h5
      rw [mul_assoc, ← hτ] at h6
      omega

/-- The length `|π|`: the number of moved points minus the number of non-trivial cycles. -/
def len (π : Perm D) : ℕ := π.support.card - π.cycleType.card

theorem two_mul_card_cycleType_le (π : Perm D) : 2 * π.cycleType.card ≤ π.support.card := by
  rw [← sum_cycleType, mul_comm, ← smul_eq_mul]
  exact Multiset.card_nsmul_le_sum fun x hx => two_le_of_mem_cycleType hx

theorem support_card_le (π : Perm D) : π.support.card ≤ 2 * len π := by
  have := two_mul_card_cycleType_le π
  unfold len; omega

theorem len_add_numCycles (π : Perm D) : len π + numCycles π = Fintype.card D := by
  have h1 := card_cycles π
  have h2 := two_mul_card_cycleType_le π
  have h3 := π.support.card_le_univ
  rw [card_fixedPoints, sum_cycleType] at h1
  unfold len; omega

theorem len_mul_le (σ τ : Perm D) : len (σ * τ) ≤ len σ + len τ := by
  have := (numCycles_mul_bounds σ _ τ le_rfl).2
  have h1 := len_add_numCycles σ
  have h2 := len_add_numCycles τ
  have h3 := len_add_numCycles (σ * τ)
  omega

/-- **Few common moved points, little cancellation.** -/
theorem le_len_mul (σ τ : Perm D) :
    len σ + len τ ≤ len (σ * τ) + 2 * ((σ.support ∩ τ.support).card - 1) := by
  have := (numCycles_mul_bounds σ _ τ le_rfl).1
  have h1 := len_add_numCycles σ
  have h2 := len_add_numCycles τ
  have h3 := len_add_numCycles (σ * τ)
  omega

theorem len_inv (σ : Perm D) : len σ⁻¹ = len σ := by
  rw [len, len, support_inv, cycleType_inv]

theorem len_conj (σ τ : Perm D) : len (τ * σ * τ⁻¹) = len σ := by
  rw [len, len, cycleType_conj, ← sum_cycleType, ← sum_cycleType, cycleType_conj]

end MathlibExt.PermutationLengthOverlap
