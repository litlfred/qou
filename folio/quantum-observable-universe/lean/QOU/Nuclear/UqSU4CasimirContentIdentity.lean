/-
  The exponent identity behind the Schur-Weyl link (proved, no hypothesis).

  For the Lie algebra gl_N the Casimir eigenvalue of the irreducible with row lengths `lam`
  is `<lam, lam + 2 rho> = sum_i lam_i (lam_i + N + 1 - 2 i)` (rows numbered from 1).  The
  Jucys-Murphy central element of the Hecke algebra acts by the box contents
  `c(b) = j - i`.  This file proves the purely arithmetical bridge between the two:
  `sum_i lam_i (lam_i + N - 1 - 2 i) = N |lam| + 2 * content(lam)` (rows numbered from 0).
  It is the integer identity under `casimir4x_eq_content`; it does NOT prove that the Hecke
  central element is the U_q(su4) Casimir, which remains the class
  `UqSU4CasimirOfYoungShape` (no instance).  Integers only; no measured value.
-/
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Data.Int.Cast.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace QOU.Nuclear

/-- Content sum of one row of length `l` in row `i` (rows from 0): `sum_{j<l} (j - i)`. -/
def rowContent (i : ℤ) : ℕ → ℤ
  | 0 => 0
  | l + 1 => rowContent i l + ((l : ℤ) - i)

/-- Per-row identity: `l (l + N - 1 - 2 i) = N l + 2 * rowContent i l`. -/
theorem row_identity (N i : ℤ) (l : ℕ) :
    (l : ℤ) * ((l : ℤ) + N - 1 - 2 * i) = N * l + 2 * rowContent i l := by
  induction l with
  | zero => simp [rowContent]
  | succ l ih =>
      simp only [rowContent, Nat.cast_succ]
      linear_combination ih

/-- Content sum of a shape with rows `lam`, starting at row index `i`. -/
def shapeContent : ℤ → List ℕ → ℤ
  | _, [] => 0
  | i, l :: ls => rowContent i l + shapeContent (i + 1) ls

/-- gl_N Casimir eigenvalue `sum_i lam_i (lam_i + N - 1 - 2 i)` of the shape, from row `i`. -/
def glCasimir (N : ℤ) : ℤ → List ℕ → ℤ
  | _, [] => 0
  | i, l :: ls => (l : ℤ) * ((l : ℤ) + N - 1 - 2 * i) + glCasimir N (i + 1) ls

/-- **Bridge identity.** `glCasimir N i lam = N * |lam| + 2 * shapeContent i lam`. -/
theorem glCasimir_eq (N : ℤ) (i : ℤ) (lam : List ℕ) :
    glCasimir N i lam = N * (lam.sum : ℤ) + 2 * shapeContent i lam := by
  induction lam generalizing i with
  | nil => simp [glCasimir, shapeContent]
  | cons l ls ih =>
      simp only [glCasimir, shapeContent, List.sum_cons, Nat.cast_add, row_identity, ih]
      ring

/-- Same-size shapes: the Casimir difference is twice the content difference. -/
theorem glCasimir_diff (N : ℤ) (lam mu : List ℕ) (h : lam.sum = mu.sum) :
    glCasimir N 0 lam - glCasimir N 0 mu = 2 * (shapeContent 0 lam - shapeContent 0 mu) := by
  rw [glCasimir_eq, glCasimir_eq, h]
  ring

/-- **Restated hypothesis (class only, no instance).** The literature statement is about the
full twist, the product of the Jucys-Murphy elements, which acts on shape `lam` by the scalar
`q^(2 * content)` (Elias-Hogancamp, arXiv 1801.00191, Introduction 1.2 and Eq. (1.11), where
the scalar is `v^(2 x(lam))`, `x` the total content).  The class says the quantum Casimir
exponent `<lam, lam + 2 rho>` of U_q(gl_N) is the exponent of that scalar, i.e. equals
`N |lam| + 2 content`; with `glCasimir_eq` this makes the exponent bookkeeping exact.  The
identification of the ribbon twist of U_q(gl_N) with the full twist is the part cited, not
proved here. -/
class TwistExponentIsCasimir (N : ℤ) (casimirExp : List ℕ → ℤ) : Prop where
  eq_twist_exponent : ∀ lam : List ℕ, casimirExp lam = N * (lam.sum : ℤ) + 2 * shapeContent 0 lam

/-- The class is satisfiable by the arithmetic Casimir exponent (consistency, not an
instance claim about U_q(gl_N)). -/
theorem glCasimir_satisfies (N : ℤ) : TwistExponentIsCasimir N (glCasimir N 0) :=
  ⟨fun lam => glCasimir_eq N 0 lam⟩

end QOU.Nuclear
