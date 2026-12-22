-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.BraidClosure

set_option autoImplicit false

/-!
# The components of the geometric closure of a braid word

`closureLink w` (`Topology/PL/BraidClosure.lean`) is built with one polygon for each least
element of a cycle of the strand permutation `endPerm w`. This file counts those polygons:
there are exactly `components w` of them, the number of cycles of the closure permutation
`closurePerm w` counted with its fixed points (`BraidKnotOctonion/BraidClosure.lean`).

Two facts give it.

* `endPerm w` is the inverse of `closurePerm w`: the strip reads the crossings left to right,
  `closurePerm` composes them the other way, and each crossing acts by a transposition, which
  is its own inverse. Inverting a permutation changes neither its cycles nor its support.
* For any permutation `σ` of a finite linear order, the least elements of its cycles number
  `σ.cycleType.card + (card - σ.support.card)`: each fixed point is the least element of its
  own one-point cycle, and the least elements of the other cycles match the cycle factors of
  `σ` one to one, through `x ↦ σ.cycleOf x`.

## What is a THEOREM here

* `prefixPerm_eq_inv` — after `s` crossings the strand permutation is
  `(closurePerm (w.take s))⁻¹`.
* `endPerm_eq_inv` — `endPerm w = (closurePerm w)⁻¹`.
* `card_cycleMins` — the least elements of the cycles of `σ` number
  `σ.cycleType.card + (n - σ.support.card)`.
* `closureLink_k_eq_components` — **the closure of `w` has exactly `components w`
  components.**
-/

namespace QOU.MathlibExt.PL

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure Equiv Equiv.Perm Finset

/-! ## 1. The strand permutation is the inverse of the closure permutation -/

variable {n : ℕ} (w : BraidWord n)

lemma prefixPerm_eq_inv {s : ℕ} (hs : s ≤ w.length) :
    prefixPerm w s = (closurePerm (w.take s))⁻¹ := by
  induction s with
  | zero => simp [prefixPerm]
  | succ s ih =>
    have hlt : s < w.length := hs
    rw [List.take_succ, List.getElem?_eq_getElem hlt, Option.toList_some, closurePerm_append,
      closurePerm_cons, closurePerm_nil, mul_one, mul_inv_rev, ← ih hlt.le]
    simp only [prefixPerm, hlt, dite_true, crossingSwap, swap_inv, List.get_eq_getElem]

lemma endPerm_eq_inv : endPerm w = (closurePerm w)⁻¹ := by
  rw [endPerm, prefixPerm_eq_inv w le_rfl, List.take_length]

/-! ## 2. Counting the least elements of the cycles -/

section count

variable {α : Type*} [Fintype α] [DecidableEq α] [LinearOrder α]

open Classical in
/-- The least elements of the cycles of `σ`, fixed points included. -/
noncomputable def cycleMins (σ : Perm α) : Finset α :=
  univ.filter fun r => ∀ s, σ.SameCycle r s → r ≤ s

open Classical in
lemma mem_cycleMins {σ : Perm α} {r : α} :
    r ∈ cycleMins σ ↔ ∀ s, σ.SameCycle r s → r ≤ s := by
  simp [cycleMins]

lemma cycleMins_inv (σ : Perm α) : cycleMins σ⁻¹ = cycleMins σ := by
  ext r; simp only [mem_cycleMins, sameCycle_inv]

open Classical in
/-- **The least elements of the cycles of `σ` number `σ.cycleType.card + (card - #support)`.** -/
theorem card_cycleMins (σ : Perm α) :
    (cycleMins σ).card = σ.cycleType.card + (Fintype.card α - σ.support.card) := by
  -- split the minima into fixed points and the rest
  have hsplit := Finset.filter_card_add_filter_neg_card_eq_card
    (s := cycleMins σ) (fun r => r ∈ σ.support)
  -- every fixed point is a minimum: its cycle is itself
  have hfix : (cycleMins σ).filter (fun r => r ∉ σ.support) = σ.supportᶜ := by
    ext r
    simp only [mem_filter, mem_compl, and_iff_right_iff_imp]
    intro hr
    rw [mem_cycleMins]
    intro s hs
    rw [mem_support, not_not] at hr
    exact (hs.eq_of_left hr).le
  have hcfix : ((cycleMins σ).filter (fun r => r ∉ σ.support)).card
      = Fintype.card α - σ.support.card := by
    rw [hfix, card_compl]
  -- the other minima match the cycle factors through `cycleOf`
  have hcyc : ((cycleMins σ).filter (fun r => r ∈ σ.support)).card = σ.cycleType.card := by
    rw [cycleType_def, Multiset.card_map, ← Finset.card_def]
    refine Finset.card_bij (fun r _ => σ.cycleOf r) ?_ ?_ ?_
    · intro r hr
      exact cycleOf_mem_cycleFactorsFinset_iff.mpr (mem_filter.mp hr).2
    · intro r hr r' hr' h
      simp only at h
      obtain ⟨hrm, hrs⟩ := mem_filter.mp hr
      obtain ⟨hrm', hrs'⟩ := mem_filter.mp hr'
      have hr'c : r' ∈ (σ.cycleOf r').support := mem_support_cycleOf_iff.mpr ⟨.refl _ _, hrs'⟩
      rw [← h, mem_support_cycleOf_iff] at hr'c
      exact le_antisymm (mem_cycleMins.mp hrm _ hr'c.1)
        (mem_cycleMins.mp hrm' _ hr'c.1.symm)
    · intro c hc
      obtain ⟨a, ha⟩ := (mem_cycleFactorsFinset_iff.mp hc).1.nonempty_support
      have hca := cycle_is_cycleOf ha hc
      have has : a ∈ σ.support := by
        rw [← cycleOf_mem_cycleFactorsFinset_iff, ← hca]; exact hc
      -- the least element of the cycle through `a`
      let S := univ.filter fun s => σ.SameCycle a s
      have hS : S.Nonempty := ⟨a, by simp [S, SameCycle.refl]⟩
      have hm := Finset.min'_mem S hS
      simp only [S, mem_filter, mem_univ, true_and] at hm
      refine ⟨S.min' hS, ?_, ?_⟩
      · refine mem_filter.mpr ⟨mem_cycleMins.mpr fun s hs => ?_, ?_⟩
        · exact Finset.min'_le S s (by simp [S, hm.trans hs])
        · exact (hm.mem_support_iff).mp has
      · rw [hca]; exact hm.symm.cycleOf_eq
  omega

end count

/-! ## 3. The closure has `components w` components -/

lemma reps_eq_cycleMins : reps w = cycleMins (endPerm w) := by
  ext r; simp [reps, mem_cycleMins]

/-- **The geometric closure of a braid word has exactly `components w` components**, one for
each cycle of the closure permutation, fixed points included. -/
theorem closureLink_k_eq_components : (closureLink w).k = components w := by
  rw [closureLink_k, reps_eq_cycleMins, endPerm_eq_inv, cycleMins_inv, card_cycleMins,
    Fintype.card_fin, components]

end GeomBraid

end QOU.MathlibExt.PL
