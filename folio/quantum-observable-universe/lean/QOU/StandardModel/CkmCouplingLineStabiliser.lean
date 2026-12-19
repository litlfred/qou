/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.ZMod.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

set_option autoImplicit false

/-!
# The coupling-line stabiliser table (bean `qou-juqp`)

`S₅` acts on Bring's surface; the face rotation `c5` generates a cyclic subgroup `C₅`, and its
normaliser acts on the four `C₅` eigenlines of `H^{1,0}(Bring)` through the conjugation
exponent `k ∈ (ℤ/5)ˣ`, `g c5 g⁻¹ = c5 ^ k`. A line can be marked by a residual symmetry `H`
exactly when every element of `H ∩ N(C₅)` acts with `k = 1`.

This file checks the two rows of the table that the remark
`rem:ckm-coupling-line-stabiliser` relies on:

* `threeTwo_split_acts_by_pm_one`, `threeTwo_split_realises_minus_one`: if `g` preserves the
  3+2 split `{0,1,2} ∪ {3,4}` (colour strands, unordered weak pair), then `k = ±1`, and
  `k = -1` occurs. So the 3+2 split leaves an unordered pair `{d, -d}` of lines.
* `labelled_pair_acts_trivially`: if `g` fixes both weak strands `3` and `4`, then `k = 1`.
  So labelling the weak strands marks a line.

The reduction behind both: a permutation normalising `c5` is affine, `g x = g 0 + k·x`
(`affine_of_conj`), so the claims become finite checks over `(g 0, k) ∈ (ℤ/5)²`.
Pure finite group theory; no measured value enters.

-- Ref: [leitner2026] appendix-standard-model, rem:ckm-coupling-line-stabiliser
-/

namespace QOU.StandardModel.CkmCouplingLineStabiliser

open Equiv Fin.NatCast Fin.CommRing

/-- The face rotation of Bring's surface, as the 5-cycle `x ↦ x + 1` on `Fin 5`. -/
def c5 : Perm (Fin 5) := finRotate 5

theorem c5_pow_apply (n : ℕ) (x : Fin 5) : (c5 ^ n) x = x + (n : Fin 5) := by
  induction n generalizing x with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, Perm.mul_apply, ih]
    simp only [c5, finRotate_succ_apply, Nat.cast_succ]
    ring

/-- A permutation that conjugates `c5` to `c5 ^ k` is affine with slope `k`. -/
theorem affine_of_conj {g : Perm (Fin 5)} {k : ℕ} (h : g * c5 * g⁻¹ = c5 ^ k) :
    ∀ x : Fin 5, g x = g 0 + x * (k : Fin 5) := by
  have step : ∀ x : Fin 5, g (x + 1) = g x + (k : Fin 5) := by
    intro x
    have := congrArg (fun p : Perm (Fin 5) => p (g x)) h
    simp only [Perm.mul_apply, Perm.inv_apply_self, c5_pow_apply] at this
    simpa [c5, finRotate_succ_apply] using this
  have hn : ∀ n : ℕ, g (n : Fin 5) = g 0 + (n : Fin 5) * (k : Fin 5) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [Nat.cast_succ, step, ih]; ring
  intro x
  have := hn x.val
  simpa using this

/-- An affine map preserving `{0,1,2}` has slope `±1`. -/
theorem affine_threeTwo :
    ∀ b k : Fin 5, (∀ i : Fin 5, i.val < 3 ↔ (b + i * k).val < 3) → k = 1 ∨ k = 4 := by
  decide

/-- An affine map fixing `3` and `4` has slope `1`. -/
theorem affine_labelled : ∀ b k : Fin 5, b + 3 * k = 3 → b + 4 * k = 4 → k = 1 := by
  decide

/-- The 3+2 split acts on the `C₅` lines by `k = ±1`. -/
theorem threeTwo_split_acts_by_pm_one {g : Perm (Fin 5)}
    (hS : ∀ i : Fin 5, i.val < 3 ↔ (g i).val < 3) {k : ℕ}
    (h : g * c5 * g⁻¹ = c5 ^ k) : (k : Fin 5) = 1 ∨ (k : Fin 5) = 4 := by
  have ha := affine_of_conj h
  exact affine_threeTwo (g 0) k (fun i => by rw [← ha i]; exact hS i)

/-- The double transposition: a colour transposition times the weak-strand swap. -/
def tau : Perm (Fin 5) := swap (0 : Fin 5) 2 * swap (3 : Fin 5) 4

/-- `k = -1` is realised inside the 3+2 split, so the split marks only the pair `{d, -d}`. -/
theorem threeTwo_split_realises_minus_one :
    (∀ i : Fin 5, i.val < 3 ↔ (tau i).val < 3) ∧ tau * c5 * tau⁻¹ = c5 ^ 4 := by
  unfold tau c5
  decide

/-- Fixing both weak strands forces `k = 1`: labelled weak strands mark a single line. -/
theorem labelled_pair_acts_trivially {g : Perm (Fin 5)} (h3 : g 3 = 3) (h4 : g 4 = 4)
    {k : ℕ} (h : g * c5 * g⁻¹ = c5 ^ k) : (k : Fin 5) = 1 := by
  have ha := affine_of_conj h
  exact affine_labelled (g 0) k (by rw [← ha 3]; exact h3) (by rw [← ha 4]; exact h4)

end QOU.StandardModel.CkmCouplingLineStabiliser
