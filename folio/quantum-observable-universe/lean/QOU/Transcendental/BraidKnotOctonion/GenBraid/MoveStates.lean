/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.GenBraid.Slab

set_option autoImplicit false

/-!
# The pair motions of the second Reidemeister move and of far commutation

A pair of strands on a slab of five breakpoints `0, …, 4` is recorded by the depth `α` below the
upper level `-ℓ` and the height `z` of each strand at each breakpoint (`GenBraid.pairSt`). A
crossing of sign `ε = ±1` is depths `(0, 1/2, 1)` and `(1, 1/2, 0)` over two pieces, with the
strand that starts at depth `0` at height `ε` in the middle (the `stripYZ` picture of
`BraidClosure.lean`).

**Second Reidemeister move** (`rA0 … rA3`, `rB0 … rB3`): from the straight pair `0` to the pair
`3` that crosses and crosses back, in three straight-line steps:

1. lift: the strand `A` goes up to `z = ε`, `B` down to `z = -ε`, on breakpoints `1, 2, 3`
   (the depths separate them);
2. move: the depths go to `(1/2, 1, 1/2)` and `(1/2, 0, 1/2)` (the heights separate them);
3. lower: the heights at breakpoint `2` go back to `0` (the depths separate them there).

**Far commutation** (`cA0 … cA3`, `cB0 … cB3`): from the pair crossing on the first two pieces
(`0`) to the pair crossing on the last two (`3`): lift the crossed part, move the depths back,
lower the uncrossed part.

On each piece of each step a functional `α · Δy + β · Δz` with `α, β ∈ {-1, 0, 1, ε}` is positive
at both ends; `PairOK` holds along every step (`pairOK_rII_*`, `pairOK_far_*`).

## What is a DEFINITION here

* `GenBraid.st5` — a state of one strand on the five breakpoints.
* `GenBraid.rA0 … rB3`, `GenBraid.cA0 … cB3` — the states of the two motions.

## What is a THEOREM here

* `GenBraid.pairOK_rII_01`, `_12`, `_23` — the strands of the pair never meet in the steps of
  the second Reidemeister move.
* `GenBraid.pairOK_far_01`, `_12`, `_23` — likewise for far commutation.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace GenBraid

/-- A state of one strand on breakpoints `0, …, 4`: depth below the upper level, and height. -/
def st5 (a0 a1 a2 a3 a4 : ℝ × ℝ) (k : ℕ) : ℝ × ℝ :=
  if k = 0 then a0 else if k = 1 then a1 else if k = 2 then a2 else if k = 3 then a3 else a4

/-! ## The second Reidemeister move -/

/-- Straight. -/
noncomputable def rA0 : ℕ → ℝ × ℝ := st5 (0, 0) (0, 0) (0, 0) (0, 0) (0, 0)
noncomputable def rB0 : ℕ → ℝ × ℝ := st5 (1, 0) (1, 0) (1, 0) (1, 0) (1, 0)
/-- Lifted. -/
noncomputable def rA1 (ε : ℝ) : ℕ → ℝ × ℝ := st5 (0, 0) (0, ε) (0, ε) (0, ε) (0, 0)
noncomputable def rB1 (ε : ℝ) : ℕ → ℝ × ℝ := st5 (1, 0) (1, -ε) (1, -ε) (1, -ε) (1, 0)
/-- Moved. -/
noncomputable def rA2 (ε : ℝ) : ℕ → ℝ × ℝ := st5 (0, 0) (1 / 2, ε) (1, ε) (1 / 2, ε) (0, 0)
noncomputable def rB2 (ε : ℝ) : ℕ → ℝ × ℝ := st5 (1, 0) (1 / 2, -ε) (0, -ε) (1 / 2, -ε) (1, 0)
/-- Crossing and crossing back. -/
noncomputable def rA3 (ε : ℝ) : ℕ → ℝ × ℝ := st5 (0, 0) (1 / 2, ε) (1, 0) (1 / 2, ε) (0, 0)
noncomputable def rB3 (ε : ℝ) : ℕ → ℝ × ℝ := st5 (1, 0) (1 / 2, -ε) (0, 0) (1 / 2, -ε) (1, 0)

/-! ## Far commutation -/

/-- Crossing on the first two pieces. -/
noncomputable def cA0 (ε : ℝ) : ℕ → ℝ × ℝ := st5 (0, 0) (1 / 2, ε) (1, 0) (1, 0) (1, 0)
noncomputable def cB0 (ε : ℝ) : ℕ → ℝ × ℝ := st5 (1, 0) (1 / 2, -ε) (0, 0) (0, 0) (0, 0)
/-- The crossed part lifted. -/
noncomputable def cA1 (ε : ℝ) : ℕ → ℝ × ℝ := st5 (0, 0) (1 / 2, ε) (1, ε) (1, ε) (1, 0)
noncomputable def cB1 (ε : ℝ) : ℕ → ℝ × ℝ := st5 (1, 0) (1 / 2, -ε) (0, -ε) (0, -ε) (0, 0)
/-- The depths moved back. -/
noncomputable def cA2 (ε : ℝ) : ℕ → ℝ × ℝ := st5 (0, 0) (0, ε) (0, ε) (1 / 2, ε) (1, 0)
noncomputable def cB2 (ε : ℝ) : ℕ → ℝ × ℝ := st5 (1, 0) (1, -ε) (1, -ε) (1 / 2, -ε) (0, 0)
/-- Crossing on the last two pieces. -/
noncomputable def cA3 (ε : ℝ) : ℕ → ℝ × ℝ := st5 (0, 0) (0, 0) (0, 0) (1 / 2, ε) (1, 0)
noncomputable def cB3 (ε : ℝ) : ℕ → ℝ × ℝ := st5 (1, 0) (1, 0) (1, 0) (1 / 2, -ε) (0, 0)

/-- Try the separating functionals `α · Δy + β · Δz`, `α, β ∈ {-1, 0, 1}`, on one piece. -/
macro "pair_sep" : tactic => `(tactic| first
  | (refine ⟨1, 0, ?_, ?_⟩ <;> norm_num [st5] <;> linarith)
  | (refine ⟨-1, 0, ?_, ?_⟩ <;> norm_num [st5] <;> linarith)
  | (refine ⟨0, 1, ?_, ?_⟩ <;> norm_num [st5] <;> linarith)
  | (refine ⟨0, -1, ?_, ?_⟩ <;> norm_num [st5] <;> linarith)
  | (refine ⟨1, 1, ?_, ?_⟩ <;> norm_num [st5] <;> linarith)
  | (refine ⟨1, -1, ?_, ?_⟩ <;> norm_num [st5] <;> linarith)
  | (refine ⟨-1, 1, ?_, ?_⟩ <;> norm_num [st5] <;> linarith)
  | (refine ⟨-1, -1, ?_, ?_⟩ <;> norm_num [st5] <;> linarith))

/-- Check `PairOK` for a straight-line step between two states, with `ε` a numeral. -/
macro "pair_ok" : tactic => `(tactic| (
  refine ⟨fun k hk => ?_, fun k hk => ?_⟩
  · interval_cases k <;>
      simp only [st5, Prod.smul_fst, Prod.fst_add, smul_eq_mul, Set.mem_Icc] <;> norm_num <;>
      (try constructor) <;> (try constructor) <;> (try constructor) <;> linarith
  · interval_cases k <;> pair_sep))

section
variable (ε : ℝ) (hε : ε = 1 ∨ ε = -1) (s : ℝ) (hs : s ∈ Icc (0 : ℝ) 1)
include hε hs

theorem pairOK_rII_01 : PairOK 4 (fun k => (1 - s) • rA0 k + s • rA1 ε k)
    (fun k => (1 - s) • rB0 k + s • rB1 ε k) := by
  obtain ⟨hs0, hs1⟩ := hs
  rcases hε with rfl | rfl <;> simp only [rA0, rB0, rA1, rB1] <;> pair_ok

theorem pairOK_rII_12 : PairOK 4 (fun k => (1 - s) • rA1 ε k + s • rA2 ε k)
    (fun k => (1 - s) • rB1 ε k + s • rB2 ε k) := by
  obtain ⟨hs0, hs1⟩ := hs
  rcases hε with rfl | rfl <;> simp only [rA1, rB1, rA2, rB2] <;> pair_ok

theorem pairOK_rII_23 : PairOK 4 (fun k => (1 - s) • rA2 ε k + s • rA3 ε k)
    (fun k => (1 - s) • rB2 ε k + s • rB3 ε k) := by
  obtain ⟨hs0, hs1⟩ := hs
  rcases hε with rfl | rfl <;> simp only [rA2, rB2, rA3, rB3] <;> pair_ok

theorem pairOK_far_01 : PairOK 4 (fun k => (1 - s) • cA0 ε k + s • cA1 ε k)
    (fun k => (1 - s) • cB0 ε k + s • cB1 ε k) := by
  obtain ⟨hs0, hs1⟩ := hs
  rcases hε with rfl | rfl <;> simp only [cA0, cB0, cA1, cB1] <;> pair_ok

theorem pairOK_far_12 : PairOK 4 (fun k => (1 - s) • cA1 ε k + s • cA2 ε k)
    (fun k => (1 - s) • cB1 ε k + s • cB2 ε k) := by
  obtain ⟨hs0, hs1⟩ := hs
  rcases hε with rfl | rfl <;> simp only [cA1, cB1, cA2, cB2] <;> pair_ok

theorem pairOK_far_23 : PairOK 4 (fun k => (1 - s) • cA2 ε k + s • cA3 ε k)
    (fun k => (1 - s) • cB2 ε k + s • cB3 ε k) := by
  obtain ⟨hs0, hs1⟩ := hs
  rcases hε with rfl | rfl <;> simp only [cA2, cB2, cA3, cB3] <;> pair_ok

end

/-- A straight-line step read backwards. -/
lemma pairOK_symm {L : ℕ} (A A' B B' : ℕ → ℝ × ℝ) (s : ℝ)
    (h : PairOK L (fun k => (1 - (1 - s)) • A' k + (1 - s) • A k)
      (fun k => (1 - (1 - s)) • B' k + (1 - s) • B k)) :
    PairOK L (fun k => (1 - s) • A k + s • A' k) (fun k => (1 - s) • B k + s • B' k) := by
  have e : ∀ X Y : ℕ → ℝ × ℝ, (fun k => (1 - (1 - s)) • Y k + (1 - s) • X k) =
      (fun k => (1 - s) • X k + s • Y k) := fun X Y => by
    funext k; rw [sub_sub_cancel, add_comm]
  rwa [e, e] at h

end GenBraid

end QOU.MathlibExt.PL
