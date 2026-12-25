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

This file checks every row of the table in the remark `rem:ckm-coupling-line-stabiliser`:

* `S₅`: `mulPerm_conj`, every unit `k` is realised by `x ↦ k·x`.
* `S₄` (the `4+1` split, strand `0` set apart): `fourOne_split_realises_all`, the same maps fix
  strand `0`, so every unit is realised.
* `A₅`: `even_normaliser_acts_by_pm_one`, an even permutation normalising `C₅` acts by `k = ±1`;
  `tau_even` and `threeTwo_split_realises_minus_one` show `k = -1` occurs.
* `S₃ × S₂` (the 3+2 split `{0,1,2} ∪ {3,4}`): `threeTwo_split_acts_by_pm_one`,
  `threeTwo_split_realises_minus_one`, so the split leaves an unordered pair `{d, -d}` of lines.
* `S₃ × 1` (weak strands labelled): `labelled_pair_acts_trivially`, `k = 1`, so labelling the
  weak strands marks a line.

The reduction behind all rows: a permutation normalising `c5` is affine, `g x = g 0 + k·x`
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
    simp only [Perm.mul_apply, Perm.inv_def, Equiv.symm_apply_apply, c5_pow_apply] at this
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


/-- The units of `ℤ/5`, as nonzero residues. -/
abbrev Unit5 := {k : Fin 5 // k ≠ 0}

/-- Inverse table of the units of `ℤ/5`. -/
def inv5 : Fin 5 → Fin 5 := ![0, 1, 3, 2, 4]

/-- Multiplication by a unit, `x ↦ k·x`, as a permutation of the five strands. -/
def mulPerm (k : Unit5) : Perm (Fin 5) where
  toFun x := x * k.val
  invFun x := x * inv5 k.val
  left_inv := by revert k; decide
  right_inv := by revert k; decide

/-- `S₅` row: every unit is realised, by `x ↦ k·x`. -/
theorem mulPerm_conj : ∀ k : Unit5, mulPerm k * c5 * (mulPerm k)⁻¹ = c5 ^ k.val.val := by
  decide

/-- `S₄` row (the `4+1` split, strand `0` set apart): `x ↦ k·x` fixes strand `0` and realises
every unit, so this split cannot mark a line. -/
theorem fourOne_split_realises_all :
    ∀ k : Unit5, mulPerm k 0 = 0 ∧ mulPerm k * c5 * (mulPerm k)⁻¹ = c5 ^ k.val.val := by
  decide

theorem sign_c5 : Perm.sign c5 = 1 := by unfold c5; decide

theorem sign_mulPerm : ∀ k : Unit5, Perm.sign (mulPerm k) = 1 → k.val = 1 ∨ k.val = 4 := by
  decide

/-- `A₅` row: an even permutation normalising `C₅` acts on the lines by `k = ±1`. -/
theorem even_normaliser_acts_by_pm_one {g : Perm (Fin 5)} (hg : Perm.sign g = 1) {k : ℕ}
    (h : g * c5 * g⁻¹ = c5 ^ k) : (k : Fin 5) = 1 ∨ (k : Fin 5) = 4 := by
  have ha := affine_of_conj h
  have hk : (k : Fin 5) ≠ 0 := by
    intro h0
    have h01 : g 0 = g 1 := by rw [ha 0, ha 1, h0]; ring
    exact absurd (g.injective h01) (by decide)
  have hdec : g = c5 ^ (g 0).val * mulPerm ⟨(k : Fin 5), hk⟩ := by
    ext x
    rw [Perm.mul_apply, c5_pow_apply, ha x]
    simp only [mulPerm, Equiv.coe_fn_mk, Fin.cast_val_eq_self]
    ring_nf
  have hs : Perm.sign (mulPerm ⟨(k : Fin 5), hk⟩) = 1 := by
    rw [hdec, Perm.sign_mul, map_pow, sign_c5, one_pow, one_mul] at hg
    exact hg
  exact sign_mulPerm ⟨(k : Fin 5), hk⟩ hs

/-- `A₅` row, realisation: the double transposition `tau` is even and acts by `k = -1`. -/
theorem tau_even : Perm.sign tau = 1 := by unfold tau; decide

end QOU.StandardModel.CkmCouplingLineStabiliser
