/-
Copyright (c) 2026 litlfred. All rights reserved.

# Doppler in folding: branching shift and dilation covariance (scope a, Conditional)

Companion to `computations/probes/doppler_fold/` (PR 12532). Two exact facts, no empirical input:

* **Branching shift.** Adding a box `b ∉ Y` to a finite set of cells shifts the content exponent
  `2 · Σ content` by `2 · content b`, so the multiplicative Jucys–Murphy product
  `q ^ (2 Σ content)` is multiplied by `q ^ (2 · content b)`. The content differences along a
  standard tableau are not constantly `+1` (hook witness).
* **Dilation covariance.** The bilateral band operator of the quantum-plane Casimir
  `(C f)(k) = τ^{-k} (a f(k) − b f(k+1) − b f(k−1))`, with `a = 1 + τ^{-ℓ}`, `b = r^{-ℓ}`
  (Arhancet, 2610.00649, (8.5)), satisfies `C (T f) = τ · T (C f)` for the unit shift `T`.
  This is a literal statement about that operator; it does NOT say strand folding acts as `T`.

Generic `[CommRing R]` with units `Rˣ` for negative exponents; no division, no archimedean input (§7c).
-/
import Mathlib.Data.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic

namespace QOU.Probes.DopplerBranching

/-- A cell `(row, col)` with content `col - row`. -/
abbrev Cell := ℕ × ℕ

def content (s : Cell) : ℤ := (s.2 : ℤ) - (s.1 : ℤ)

/-- Twice the content sum, the exponent of the multiplicative Jucys–Murphy product. -/
def twistExp (Y : Finset Cell) : ℤ := 2 * Y.sum content

theorem twistExp_insert (Y : Finset Cell) (b : Cell) (hb : b ∉ Y) :
    twistExp (insert b Y) = twistExp Y + 2 * content b := by
  unfold twistExp
  rw [Finset.sum_insert hb]
  ring

theorem qTracker_insert {R : Type*} [CommRing R] (q : Rˣ)
    (Y : Finset Cell) (b : Cell) (hb : b ∉ Y) :
    q ^ twistExp (insert b Y) = q ^ twistExp Y * q ^ (2 * content b) := by
  rw [twistExp_insert Y b hb, zpow_add]

/-- Hook witness: along the tableau `(0,0),(0,1),(1,0)` consecutive content differences are
`+1` then `−2`, so a universal `+1` content step per fold is false. -/
theorem no_constant_unit_step_on_hook :
    content (0, 1) - content (0, 0) = 1 ∧ content (1, 0) - content (0, 1) = -2 := by
  unfold content
  decide

/-- Band operator of the quantum-plane Casimir: `(C f)(k) = τ^{-k}(a f k − b f(k+1) − b f(k−1))`,
with `τ` a unit (negative exponents are taken in `Rˣ`). -/
def bandOp {R : Type*} [CommRing R] (τ : Rˣ) (a b : R) (f : ℤ → R) (k : ℤ) : R :=
  ((τ ^ (-k) : Rˣ) : R) * (a * f k - b * f (k + 1) - b * f (k - 1))

/-- Unit shift `(T f)(k) = f (k+1)`. -/
def shift {R : Type*} [CommRing R] (f : ℤ → R) (k : ℤ) : R := f (k + 1)

/-- **Dilation covariance** `C (T f) = τ · T (C f)`, exactly, for every `a b` and every
`f : ℤ → R` (a literal statement about the Arhancet band operator, scope (a)). -/
theorem bandOp_shift {R : Type*} [CommRing R] (τ : Rˣ) (a b : R) (f : ℤ → R) :
    bandOp τ a b (shift f) = fun k => (τ : R) * shift (bandOp τ a b f) k := by
  funext k
  have h : τ * τ ^ (-(k + 1)) = τ ^ (-k) := by
    rw [show -(k + 1) = -k + (-1) by ring, zpow_add, zpow_neg_one]
    simp
  have h' : (τ : R) * ((τ ^ (-(k + 1)) : Rˣ) : R) = ((τ ^ (-k) : Rˣ) : R) := by
    rw [← Units.val_mul, h]
  unfold bandOp shift
  have e1 : k + 1 - 1 = k := by ring
  have e3 : k - 1 + 1 = k := by ring
  show ((τ ^ (-k) : Rˣ) : R) * (a * f (k + 1) - b * f (k + 1 + 1) - b * f (k - 1 + 1)) =
    (τ : R) * (((τ ^ (-(k + 1)) : Rˣ) : R) * (a * f (k + 1) - b * f (k + 1 + 1) - b * f (k + 1 - 1)))
  rw [e1, e3, ← mul_assoc, h']

#print axioms twistExp_insert
#print axioms qTracker_insert
#print axioms no_constant_unit_step_on_hook
#print axioms bandOp_shift

end QOU.Probes.DopplerBranching
