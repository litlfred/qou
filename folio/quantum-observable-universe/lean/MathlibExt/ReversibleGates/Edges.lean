/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import MathlibExt.ReversibleGates.Basic
import Mathlib.GroupTheory.Perm.ClosureSwap
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Data.Finset.Lattice.Basic
import Mathlib.Data.Fintype.Pi

/-!
# Swaps of neighbouring states

Two states are neighbours if they differ on one wire. The swap of two neighbours is a gate that is
controlled by all other wires, up to NOT gates (`edge_ones`, `swap_flips`). Every permutation of the
states is a product of such swaps (`mem_of_edges`).
-/

namespace MathlibExt.ReversibleGates

open Equiv

variable {ι : Type*} [DecidableEq ι]

/-- Flip the bit on the wire `t`. -/
def nb (z : ι → Bool) (t : ι) : ι → Bool := fun u => if u = t then !z t else z u

theorem nb_ne (z : ι → Bool) (t : ι) : nb z t ≠ z := fun h => by
  have := congrFun h t
  rw [nb, if_pos rfl] at this
  exact Bool.not_ne_self _ this

theorem nb_nb (z : ι → Bool) (t : ι) : nb (nb z t) t = z := by
  funext u
  by_cases h : u = t
  · subst h; simp [nb]
  · simp [nb, h]

theorem nb_comm (z : ι → Bool) (t u : ι) : nb (nb z t) u = nb (nb z u) t := by
  funext w
  by_cases h : w = t <;> by_cases k : w = u <;> by_cases l : t = u <;> simp_all [nb]

/-- Flip the bits on the wires where `c` is `1`. -/
def flips (c : ι → Bool) : Perm (ι → Bool) where
  toFun x u := xor (c u) (x u)
  invFun x u := xor (c u) (x u)
  left_inv x := funext fun u => by simp
  right_inv x := funext fun u => by simp

omit [DecidableEq ι] in
theorem flips_apply (c x : ι → Bool) (u : ι) : flips c x u = xor (c u) (x u) := rfl

theorem flips_nb (c x : ι → Bool) (t : ι) : flips c (nb x t) = nb (flips c x) t := by
  funext u
  by_cases h : u = t
  · subst h; simp [nb, flips_apply]
  · simp [nb, flips_apply, h]

variable [Fintype ι]

/-- The products of NOT gates are circuits. -/
theorem flips_mem (c : ι → Bool) : flips c ∈ Circuits ι := by
  have key : ∀ s : Finset ι, flips (fun u => decide (u ∈ s)) ∈ Circuits ι := by
    intro s
    induction s using Finset.induction_on with
    | empty =>
      have : flips (fun u : ι => decide (u ∈ (∅ : Finset ι))) = 1 :=
        Equiv.ext fun x => funext fun u => by simp [flips_apply]
      rw [this]; exact one_mem _
    | insert a s ha ih =>
      have : flips (fun u : ι => decide (u ∈ insert a s)) = gate ∅ a * flips fun u => decide (u ∈ s) :=
        Equiv.ext fun x => funext fun u => by
          rw [Perm.mul_apply, gate_apply]
          by_cases h : u = a
          · subst h; simp [flips_apply, ha, ctrl, Bool.xor_comm]
          · simp [flips_apply, h]
      rw [this]
      exact mul_mem (Subgroup.subset_closure ⟨∅, a, Finset.notMem_empty a, by simp, rfl⟩) ih
  have : c = fun u => decide (u ∈ Finset.univ.filter fun u => c u = true) := funext fun u => by simp
  rw [this]; exact key _

/-- The state in which all bits are `1`. -/
def ones : ι → Bool := fun _ => true

/-- The gate controlled by all other wires swaps the state `1…1` with its neighbour. -/
theorem edge_ones (t : ι) : gate (Finset.univ.erase t) t = swap ones (nb ones t) := by
  refine Equiv.ext fun x => ?_
  have c : ctrl (Finset.univ.erase t) t x = decide (∀ s, s ≠ t → x s = true) := by
    unfold ctrl; exact decide_eq_decide.2 (by simp)
  by_cases h : ∀ s, s ≠ t → x s = true
  · have r : gate (Finset.univ.erase t) t x = nb x t := funext fun u => by
      rw [gate_apply, c, decide_eq_true h, nb, Bool.xor_true]
    rw [r]
    cases k : x t
    · have : x = nb ones t := funext fun u => by
        by_cases e : u = t
        · subst e; rw [k]; simp [nb, ones]
        · rw [h u e]; simp [nb, ones, e]
      rw [this, nb_nb, swap_apply_right]
    · have : x = ones := funext fun u => by
        by_cases e : u = t
        · subst e; exact k
        · exact h u e
      rw [this, swap_apply_left]
  · have r : gate (Finset.univ.erase t) t x = x := funext fun u => by
      rw [gate_apply, c, decide_eq_false h, Bool.xor_false]
      split_ifs with e
      · rw [e]
      · rfl
    rw [r, swap_apply_of_ne_of_ne]
    · rintro rfl; exact h fun _ _ => rfl
    · rintro rfl; exact h fun s hs => by simp [nb, ones, hs]

omit [DecidableEq ι] in
/-- Swaps are moved by NOT gates. -/
theorem swap_flips (c x y : ι → Bool) :
    swap (flips c x) (flips c y) = flips c * swap x y * (flips c)⁻¹ := swap_apply_apply _ _ _

omit [DecidableEq ι] [Fintype ι] in
/-- Every state is reached from `1…1` by NOT gates. -/
theorem exists_flips (z : ι → Bool) : ∃ c, z = flips c ones :=
  ⟨fun u => !z u, funext fun u => by simp [flips_apply, ones]⟩

/-- A subgroup that contains all swaps of neighbours contains all swaps. -/
theorem swap_mem_of_edges {K : Subgroup (Perm (ι → Bool))} (h : ∀ z t, swap z (nb z t) ∈ K)
    (x y : ι → Bool) : swap x y ∈ K := by
  have key : ∀ (s : Finset ι) (x y : ι → Bool), (∀ u, u ∉ s → x u = y u) → swap x y ∈ K := by
    intro s
    induction s using Finset.induction_on with
    | empty =>
      intro x y e
      rw [show x = y from funext fun u => e u (Finset.notMem_empty u), swap_self]
      exact one_mem K
    | insert a s ha ih =>
      intro x y e
      by_cases k : x a = y a
      · refine ih x y fun u hu => ?_
        by_cases ua : u = a
        · rw [ua, k]
        · exact e u fun m => (Finset.mem_insert.1 m).elim ua hu
      · refine SubmonoidClass.swap_mem_trans K (ih x (nb y a) fun u hu => ?_) ?_
        · by_cases ua : u = a
          · subst ua
            rw [nb, if_pos rfl]
            cases p : x u <;> cases q : y u <;> simp_all
          · rw [nb, if_neg ua]; exact e u fun m => (Finset.mem_insert.1 m).elim ua hu
        · rw [swap_comm]; exact h y a
  exact key Finset.univ x y fun u hu => absurd (Finset.mem_univ u) hu

/-- A subgroup that contains all swaps of neighbours is everything. -/
theorem mem_of_edges {K : Subgroup (Perm (ι → Bool))} (h : ∀ z t, swap z (nb z t) ∈ K)
    (f : Perm (ι → Bool)) : f ∈ K := by
  induction f using Perm.swap_induction_on with
  | one => exact one_mem K
  | swap_mul f x y _ hf => exact mul_mem (swap_mem_of_edges h x y) hf

end MathlibExt.ReversibleGates
