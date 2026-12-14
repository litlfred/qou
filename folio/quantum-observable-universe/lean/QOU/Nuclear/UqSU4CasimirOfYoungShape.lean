/-
  q-numbers and the Jucys-Murphy content sum of a Young shape (definitions only).

  `qNat`, `qInt` and `jmContent` (the sum of `[c(b)]_q` over the boxes of a shape, the eigenvalue of
  the additive Jucys-Murphy central element) over a commutative ring with `q` and `qi` as data.

  This file used to carry the A9 premise class `UqSU4CasimirOfYoungShape`.  That class asked only
  for a difference law, which `casimir := 2 * jmContent` satisfies at every `q`, so it said nothing
  about `U_q(su4)`.  Owner card 2026-12-11 ("Yes, replace (Recommended)") replaced it with
  `QOU.Nuclear.UqSU4CasimirFromFullTwist.UqSU4CasimirOfFullTwist`, which pins the Casimir to the
  full-twist eigenvalue.  The old class is in the Recycle Bin (fsh-guts,
  `retired-lean/nuclear-a9-uqsu4-casimir-of-young-shape/`).

  Base ring (section 7c): a generic commutative ring; no ordering, no `Real`, no measured value.
-/
import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Data.Int.Cast.Basic
import Mathlib.Tactic.Ring

namespace QOU.Nuclear

section UqSU4

variable {R : Type*} [CommRing R]

/-- `[n]_q` for a natural number, by `[n+1] = [n] q⁻¹ + q^n`; `[0] = 0`, `[1] = 1`,
`[2] = q + q⁻¹`. -/
def qNat (q qi : R) : ℕ → R
  | 0 => 0
  | n + 1 => qNat q qi n * qi + q ^ n

/-- `[z]_q` for an integer, odd in `z`. -/
def qInt (q qi : R) : ℤ → R
  | Int.ofNat n => qNat q qi n
  | Int.negSucc n => - qNat q qi (n + 1)

/-- Sum of `[c(b)]_q` over the boxes of the shape with row lengths `lam`
(the Jucys-Murphy central element's eigenvalue on that shape). -/
def jmContent (q qi : R) (lam : List ℕ) : R :=
  ((List.range lam.length).flatMap fun i =>
    (List.range (lam.getD i 0)).map fun j => qInt q qi ((j : ℤ) - (i : ℤ))).sum

/-- **Classical limit.** At `q = 1` the q-number is the number. -/
theorem qNat_one (n : ℕ) : qNat (1 : R) 1 n = (n : R) := by
  induction n with
  | zero => simp [qNat]
  | succ n ih => simp [qNat, ih]

/-- At `q = 1` the integer q-number is the integer. -/
theorem qInt_one (z : ℤ) : qInt (1 : R) 1 z = (z : R) := by
  cases z with
  | ofNat n => simp [qInt, qNat_one]
  | negSucc n =>
      simp [qInt, qNat_one]

/-- `[-(n+1)]_q = -[n+1]_q`: oddness of the integer q-number on negative arguments. -/
theorem qInt_negSucc (q qi : R) (n : ℕ) :
    qInt q qi (Int.negSucc n) = - qInt q qi (Int.ofNat (n + 1)) := by
  simp [qInt]

end UqSU4

end QOU.Nuclear
