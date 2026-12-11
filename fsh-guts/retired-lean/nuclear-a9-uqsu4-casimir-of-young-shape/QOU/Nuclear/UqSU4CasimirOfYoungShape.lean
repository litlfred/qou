/-
  U_q(su4) Casimir of a Young shape: the hypothesis class (class only, no instance).

  Context.  The nucleon spin-isospin symmetry is Wigner's SU(4); its Casimir on a shape
  with rows `lam` is, up to a constant depending only on the size, twice the content sum
  (`QOU.Nuclear.NucleonSU4Characters.casimir4x_eq_content`).  The quantum analogue is the
  Jucys-Murphy element: the central element `sum_k L_k` of the type-A Hecke algebra acts
  on shape `lam` by the sum of the q-numbers `[c(b)]_q` of the box contents `c(b) = j - i`
  (Dipper-James-Murphy).  Whether that central element is the U_q(su4) Casimir through
  Schur-Weyl duality is the hypothesis carried by the class below; nothing here proves it.

  Base ring (section 7c): a generic commutative ring with `q` and its inverse `qi`
  given as data (`q * qi = 1` is a field of the class).  No ordering, no `Real`,
  no measured value.  No instance is declared.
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

/-- **The hypothesis class.** `casimir` is a candidate U_q(su4) Casimir eigenvalue on shapes
with at most four rows.  The class asserts, with no measured value, that it is
`q * qi = 1` and that for shapes of equal size its differences are twice the differences
of the Jucys-Murphy content sums (the q-analogue of
`casimir4x_eq_content`, where the size-dependent constant cancels). -/
class UqSU4CasimirOfYoungShape (q qi : R) (casimir : List ℕ → R) : Prop where
  q_mul_qi : q * qi = 1
  casimir_diff_eq_two_jm :
    ∀ lam mu : List ℕ, lam.length ≤ 4 → mu.length ≤ 4 → lam.sum = mu.sum →
      casimir lam - casimir mu = 2 * (jmContent q qi lam - jmContent q qi mu)

/-- The class is consistent at the classical point: with `casimir = 2 * jmContent`
the field `casimir_diff_eq_two_jm` holds at `q = qi = 1` (so no contradiction is built in).
This is a statement about the class, not an instance claim for U_q(su4). -/
theorem classicalCasimir_diff (lam mu : List ℕ) :
    2 * jmContent (1 : R) 1 lam - 2 * jmContent (1 : R) 1 mu
      = 2 * (jmContent (1 : R) 1 lam - jmContent (1 : R) 1 mu) := by
  ring

end UqSU4

end QOU.Nuclear
