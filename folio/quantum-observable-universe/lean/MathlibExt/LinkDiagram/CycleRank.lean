/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.CombinatorialMapEuler
import Mathlib.Dynamics.PeriodicPts.Defs

set_option autoImplicit false

/-!
# Numbering a finite set along the cycles of a permutation

Choose in each cycle of a permutation `π` a last element. Then the elements can be listed cycle after cycle, along each cycle from
the image of the last element on, so that `π` is the step to the next element in the list, except at the last elements
(`Listing`, `exists_listing`). The last elements can be chosen with any property that holds for `v` or `π v`, for each `v`.

No `sorry`, no axiom, no empirical input.
-/

namespace MathlibExt.LinkDiagram

open Equiv Equiv.Perm CombinatorialMapEuler Function

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- **A list of the elements along the cycles** `q i 0, …, q i (k i)` of `π`, `i < n`. -/
structure Listing (π : Perm V) (n : ℕ) (k : Fin n → ℕ) (q : Fin n → ℕ → V) : Prop where
  step : ∀ i, ∀ j < k i, π (q i j) = q i (j + 1)
  close : ∀ i, π (q i (k i)) = q i 0
  surj : ∀ v, ∃ i, ∃ j ≤ k i, q i j = v
  inj : ∀ i i' j j', j ≤ k i → j' ≤ k i' → q i j = q i' j' → i = i' ∧ j = j'

/-- **Listings exist**, with last elements that have a given property, if each cycle has such an element. -/
theorem exists_listing_of_cycle (π : Perm V) (R : V → Prop) (hR : ∀ v, ∃ w, π.SameCycle v w ∧ R w) :
    ∃ k q, Listing π (numCycles π) k q ∧ ∀ i, R (q i (k i)) := by
  let e : Quotient (SameCycle.setoid π) ≃ Fin (numCycles π) := Fintype.equivFin _
  have hl : ∀ i, ∃ v, e (Quotient.mk (SameCycle.setoid π) v) = i ∧ R v := fun i => by
    obtain ⟨v, hv⟩ := Quotient.exists_rep (e.symm i)
    obtain ⟨w, hw, h⟩ := hR v
    refine ⟨w, ?_, h⟩
    have : Quotient.mk (SameCycle.setoid π) w = Quotient.mk (SameCycle.setoid π) v := Quotient.sound hw.symm
    rw [this, hv, apply_symm_apply]
  choose l hl hlR using hl
  have hP : ∀ v, 0 < minimalPeriod π v := fun v =>
    minimalPeriod_pos_of_mem_periodicPts (mk_mem_periodicPts (orderOf_pos π) (by
      rw [IsPeriodicPt, IsFixedPt, ← coe_pow, pow_orderOf_eq_one]; rfl))
  have hend : ∀ v, π^[minimalPeriod π v - 1 + 1] v = v := fun v => by
    rw [Nat.sub_add_cancel (hP v)]; exact isPeriodicPt_minimalPeriod π v
  have hsc : ∀ v j, π.SameCycle v (π^[j] v) := fun v j => ⟨j, by rw [zpow_natCast, coe_pow]⟩
  refine ⟨fun i => minimalPeriod π (l i) - 1, fun i j => π^[j + 1] (l i),
    ⟨fun i j _ => (iterate_succ_apply' π _ _).symm, fun i => ?_, fun v => ?_, ?_⟩, fun i => ?_⟩
  · change π (π^[minimalPeriod π (l i) - 1 + 1] (l i)) = π^[0 + 1] (l i)
    rw [hend]; rfl
  · have h1 : π.SameCycle (l (e (Quotient.mk (SameCycle.setoid π) v))) v :=
      Quotient.exact (e.injective (hl _))
    set u := l (e (Quotient.mk (SameCycle.setoid π) v)) with hu
    obtain ⟨m, hm⟩ := h1.exists_nat_pow_eq
    rw [coe_pow] at hm
    refine ⟨_, (m + (minimalPeriod π u - 1)) % minimalPeriod π u,
      Nat.le_sub_one_of_lt (Nat.mod_lt _ (hP u)), ?_⟩
    rw [← hu, iterate_succ_apply', iterate_mod_minimalPeriod_eq, ← iterate_succ_apply' π, Nat.succ_eq_add_one,
      add_assoc, iterate_add_apply, hend, hm]
  · intro i i' j j' hj hj' h
    (try simp only at h hj hj')
    have hi : i = i' := by
      rw [← hl i, ← hl i']
      exact congrArg e (Quotient.sound ((hsc _ _).trans (h ▸ (hsc (l i') _).symm)))
    subst hi
    refine ⟨rfl, ?_⟩
    rw [iterate_succ_apply', iterate_succ_apply'] at h
    have := hP (l i)
    exact iterate_injOn_Iio_minimalPeriod (Set.mem_Iio.2 (by omega)) (Set.mem_Iio.2 (by omega)) (π.injective h)
  · change R (π^[minimalPeriod π (l i) - 1 + 1] (l i))
    rw [hend]; exact hlR i

/-- **Listings exist**, with last elements that have a given property, if one of two neighbours always has it. -/
theorem exists_listing (π : Perm V) (R : V → Prop) (hR : ∀ v, R v ∨ R (π v)) :
    ∃ k q, Listing π (numCycles π) k q ∧ ∀ i, R (q i (k i)) :=
  exists_listing_of_cycle π R fun v => (hR v).elim (fun h => ⟨v, SameCycle.refl π v, h⟩)
    fun h => ⟨π v, sameCycle_apply_right.2 (SameCycle.refl π v), h⟩

omit [Fintype V] [DecidableEq V] in
/-- The cycles in another order. -/
theorem Listing.reindex {π : Perm V} {n : ℕ} {k : Fin n → ℕ} {q : Fin n → ℕ → V} (h : Listing π n k q)
    (e : Perm (Fin n)) : Listing π n (fun i => k (e i)) fun i => q (e i) where
  step i := h.step (e i)
  close i := h.close (e i)
  surj v := by
    obtain ⟨i, j, hj, hv⟩ := h.surj v
    exact ⟨e.symm i, j, by rwa [apply_symm_apply], by rw [apply_symm_apply, hv]⟩
  inj i i' j j' hj hj' hq := by
    obtain ⟨h1, h2⟩ := h.inj _ _ _ _ hj hj' hq
    exact ⟨e.injective h1, h2⟩

/-- **The number of an element in the list.** -/
theorem Listing.exists_rank {π : Perm V} {n : ℕ} {k : Fin n → ℕ} {q : Fin n → ℕ → V} (h : Listing π n k q) :
    ∃ ρ : V → ℕ, (∀ v w, ρ v = ρ w → v = w) ∧ (∀ i, ∀ j < k i, ρ (q i (j + 1)) = ρ (q i j) + 1) ∧
      (∀ i j j', j < j' → j' ≤ k i → ρ (q i j) < ρ (q i j')) ∧
      ∀ i i' j j', i < i' → j ≤ k i → j' ≤ k i' → ρ (q i j) < ρ (q i' j') := by
  choose c p hp hq using h.surj
  set M := (∑ i, k i) + 1 with hM
  have hk : ∀ i, k i < M := fun i => Nat.lt_succ_of_le (Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_univ i))
  have hρ : ∀ i, ∀ j ≤ k i, M * (c (q i j)).val + p (q i j) = M * i.val + j := fun i j hj => by
    obtain ⟨h1, h2⟩ := h.inj _ _ _ _ (hp (q i j)) hj (hq (q i j))
    rw [h1, h2]
  refine ⟨fun v => M * (c v).val + p v, fun v w e => ?_, fun i j hj => ?_, fun i j j' hj hj' => ?_,
    fun i i' j j' hi hj hj' => ?_⟩
  · simp only at e
    have h1 := (hp v).trans_lt (hk _)
    have h2 := (hp w).trans_lt (hk _)
    have e1 : (c v).val = (c w).val := by
      have := congrArg (· / M) e
      have hM0 : 0 < M := Nat.succ_pos _
      simp only [Nat.mul_add_div hM0, Nat.div_eq_of_lt h1, Nat.div_eq_of_lt h2, add_zero] at this
      exact this
    have e2 : p v = p w := by rw [e1] at e; exact Nat.add_left_cancel e
    rw [← hq v, ← hq w, Fin.ext e1, e2]
  · simp only; rw [hρ i _ hj, hρ i j hj.le]; rfl
  · simp only; rw [hρ i _ hj', hρ i j (hj.le.trans hj')]; omega
  · simp only; rw [hρ i _ hj, hρ i' j' hj']
    have h1 := hj.trans_lt (hk i)
    have h2 : M * (i.val + 1) ≤ M * i'.val := Nat.mul_le_mul_left M hi
    rw [Nat.mul_add] at h2; omega

end MathlibExt.LinkDiagram
