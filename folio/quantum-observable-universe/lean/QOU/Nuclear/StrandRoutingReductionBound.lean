/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.StrandRoutingVertexBound

/-!
# Normal-form reduction: each deleted letter moves the cycle count by at most one

Pure finite-permutation combinatorics (Mathlib only, no `ℝ`, no empirical input).

A bond word is a product of transpositions. Expanding it in the Hecke normal form `Σ c_w T_w`
uses `T_w T_s = T_{ws}` (length up) or `T_w T_s = h T_w + T_{ws}` (length down), and
`σ⁻¹ = σ − h`. Every power of `h` in `c_w` comes from one letter that was *deleted* from the
word (its transposition not applied), so `w` is the product of the word with `k` letters
deleted and the term carries `h^k` (or higher).

* `cycleCount_sublist`: deleting `k` letters (any prefix `c` in front) changes the cycle count
  by at most `k`, so the merge count moves by at most `k`.
* `sign_sublist`: deleting `k` genuine transpositions multiplies the sign by `(-1)^k`, so the
  merge shift has the parity of `k`.

Together: a normal-form term whose merge count differs from the word's by `d` carries `h^k`
with `k ≥ |d|` and `k ≡ d (mod 2)`. The link to the Hecke expansion itself (that each `h` is one
deleted letter) is the expansion rule above, checked numerically in
`computations/probes/normal_form_reduction`; the Hecke algebra is not formalised here.
-/

set_option autoImplicit false

namespace QOU.Nuclear.StrandRoutingReductionBound

open Equiv Equiv.Perm QOU.Nuclear.StrandRoutingVertexBound

variable {α : Type*} [DecidableEq α] [Finite α]

/-- Product of a word of transpositions, left to right. -/
def wordPerm (l : List (α × α)) : Perm α := (l.map (fun p => swap p.1 p.2)).prod

/-- Left multiplication by one transposition moves the cycle count by at most one, both ways. -/
theorem cycleCount_swap_mul_le (σ : Perm α) (a b : α) :
    cycleCount (swap a b * σ) ≤ cycleCount σ + 1 := by
  have := cycleCount_le_swap_mul_add_one (swap a b * σ) a b
  rwa [← mul_assoc, swap_mul_self, one_mul] at this

/-- **Deleting letters.** If `l'` is obtained from `l` by deleting `k` letters, then for any
prefix `c` the cycle counts of `c * wordPerm l` and `c * wordPerm l'` differ by at most `k`. -/
theorem cycleCount_sublist (c : Perm α) {l' l : List (α × α)} (h : l'.Sublist l) :
    cycleCount (c * wordPerm l') ≤ cycleCount (c * wordPerm l) + (l.length - l'.length) ∧
      cycleCount (c * wordPerm l) ≤ cycleCount (c * wordPerm l') + (l.length - l'.length) := by
  induction h generalizing c with
  | slnil => simp
  | @cons l₁ l₂ p h ih =>
    obtain ⟨h1, h2⟩ := ih c
    have hl := h.length_le
    have e : c * wordPerm (p :: l₂) = swap (c p.1) (c p.2) * (c * wordPerm l₂) := by
      simp only [wordPerm, List.map_cons, List.prod_cons]
      rw [swap_apply_apply]; group
    have k1 := cycleCount_swap_mul_le (c * wordPerm l₂) (c p.1) (c p.2)
    have k2 := cycleCount_le_swap_mul_add_one (c * wordPerm l₂) (c p.1) (c p.2)
    rw [e, List.length_cons]
    constructor <;> omega
  | @cons_cons l₁ l₂ p h ih =>
    obtain ⟨h1, h2⟩ := ih (c * swap p.1 p.2)
    have e : ∀ m : List (α × α), c * wordPerm (p :: m) = c * swap p.1 p.2 * wordPerm m := by
      intro m; simp only [wordPerm, List.map_cons, List.prod_cons, mul_assoc]
    rw [e, e, List.length_cons, List.length_cons]
    constructor <;> omega

omit [Finite α] in
/-- **Parity.** Deleting `k` genuine transpositions multiplies the sign by `(-1)^k`. -/
theorem sign_sublist [Fintype α] (c : Perm α) {l' l : List (α × α)} (h : l'.Sublist l)
    (hne : ∀ p ∈ l, p.1 ≠ p.2) :
    sign (c * wordPerm l) = sign (c * wordPerm l') * (-1) ^ (l.length - l'.length) := by
  induction h generalizing c with
  | slnil => simp
  | @cons l₁ l₂ p h ih =>
    have hl := h.length_le
    have hp := hne p List.mem_cons_self
    have ih' := ih c (fun q hq => hne q (List.mem_cons_of_mem _ hq))
    rw [List.length_cons, show l₂.length + 1 - l₁.length = (l₂.length - l₁.length) + 1 by omega,
      pow_succ]
    simp only [wordPerm, List.map_cons, List.prod_cons, sign_mul, sign_swap hp] at ih' ⊢
    rw [mul_left_comm, ih']
    ac_rfl
  | @cons_cons l₁ l₂ p h ih =>
    have := ih (c * swap p.1 p.2) (fun q hq => hne q (List.mem_cons_of_mem _ hq))
    simp only [wordPerm, List.map_cons, List.prod_cons, List.length_cons, mul_assoc] at this ⊢
    simpa using this

end QOU.Nuclear.StrandRoutingReductionBound
