/-
  The exponent identity behind the Schur-Weyl link (proved, no hypothesis).

  For the Lie algebra gl_N the Casimir eigenvalue of the irreducible with row lengths `lam`
  is `<lam, lam + 2 rho> = sum_i lam_i (lam_i + N + 1 - 2 i)` (rows numbered from 1).  The
  Jucys-Murphy central element of the Hecke algebra acts by the box contents
  `c(b) = j - i`.  This file proves the purely arithmetical bridge between the two:
  `sum_i lam_i (lam_i + N - 1 - 2 i) = N |lam| + 2 * content(lam)` (rows numbered from 0).
  It is the integer identity under `casimir4x_eq_content`.  The A9 premise that pins the
  U_q(su4) Casimir is `QOU.Nuclear.UqSU4CasimirFromFullTwist.UqSU4CasimirOfFullTwist` (the
  full-twist eigenvalue).  Integers only; no measured value.
-/
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Data.Int.Cast.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Basic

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

/-- `<lam, lam + 2 rho>` for gl_N written from the weight pairing: rows from 0,
`<lam,lam> = sum lam_i^2` and `2 <lam, rho> = sum lam_i (N - 1 - 2 i)` (`rho_i = (N - 1 - 2 i)/2`). -/
def weightPairing (N : ℤ) : ℤ → List ℕ → ℤ
  | _, [] => 0
  | i, l :: ls => (l : ℤ) * (l : ℤ) + (l : ℤ) * (N - 1 - 2 * i) + weightPairing N (i + 1) ls

/-- The weight pairing is the gl_N Casimir exponent used above (arithmetic, no hypothesis). -/
theorem weightPairing_eq_glCasimir (N : ℤ) (i : ℤ) (lam : List ℕ) :
    weightPairing N i lam = glCasimir N i lam := by
  induction lam generalizing i with
  | nil => simp [weightPairing, glCasimir]
  | cons l ls ih =>
      simp only [weightPairing, glCasimir, ih]
      ring

/-- **Cited fact 1 (hypothesis, not proved here).** The ribbon element of U_q(gl_N) acts on
the simple of highest weight `lam` by `(-1)^(..) q^(<lam,lam> + 2<lam,rho>)`
(Webster, arXiv 1309.3796, section 7.2 after Definition 7.12).  `ribbonExp` is the exponent
of `q` it names; the class says it is `weightPairing`. -/
class RibbonExponentFormula (N : ℤ) (ribbonExp : List ℕ → ℤ) : Prop where
  eq_pairing : ∀ lam : List ℕ, ribbonExp lam = weightPairing N 0 lam

/-- **Fact 2 (a hypothesis of this file; proved for the seminormal representation in
`QOU.SchurWeyl.SeminormalRep.seminormalRep_fullTwist`).** The Hecke full twist acts on the
irreducible of shape `lam` by `v^(2 x(lam))`, `x` the total content (Elias-Hogancamp,
arXiv 1801.00191, section 1.2 and Eq. (1.11)).  `twistExp` is the exponent. -/
class HeckeFullTwistFormula (twistExp : List ℕ → ℤ) : Prop where
  eq_content : ∀ lam : List ℕ, twistExp lam = 2 * shapeContent 0 lam

/-- **Conditional theorem.** Granting the two cited formulas, the ribbon exponent of
U_q(gl_N) and the Hecke full-twist exponent differ by exactly `N |lam|`, a quantity that
depends only on `N` and the size, so on shapes of equal size they agree up to a constant.
The sign factor and the identification of the quantum-group variable with the Hecke
variable are not part of this statement. -/
theorem ribbon_eq_fullTwist_add_size (N : ℤ) (ribbonExp twistExp : List ℕ → ℤ)
    [hr : RibbonExponentFormula N ribbonExp] [ht : HeckeFullTwistFormula twistExp]
    (lam : List ℕ) :
    ribbonExp lam = twistExp lam + N * (lam.sum : ℤ) := by
  rw [hr.eq_pairing, ht.eq_content, weightPairing_eq_glCasimir, glCasimir_eq]
  ring

/-- Same-size shapes: ribbon exponents differ by the full-twist exponent difference. -/
theorem ribbon_diff_eq_fullTwist_diff (N : ℤ) (ribbonExp twistExp : List ℕ → ℤ)
    [RibbonExponentFormula N ribbonExp] [HeckeFullTwistFormula twistExp]
    (lam mu : List ℕ) (h : lam.sum = mu.sum) :
    ribbonExp lam - ribbonExp mu = twistExp lam - twistExp mu := by
  rw [ribbon_eq_fullTwist_add_size N ribbonExp twistExp lam,
    ribbon_eq_fullTwist_add_size N ribbonExp twistExp mu, h]
  ring

/-- **Variable identification (explicit hypothesis, not proved).** The quantum-group variable
`q` of the ribbon formula and the Hecke variable `v` of the full-twist formula are the same
element.  This is the point the crawler thread flagged as unchecked.  Both are units of a
commutative ring, so integer powers need no division. -/
class QuantumHeckeVariableIdentified {R : Type*} [CommRing R] (q v : Rˣ) : Prop where
  q_eq_v : q = v

/-- **Scalar form.** With the three hypotheses (ribbon formula, full-twist formula, variable
identification) the ribbon scalar `q^(ribbon exponent)` equals the full-twist scalar
`v^(2 x(lam))` times `q^(N |lam|)`.  Signs are not part of this statement. -/
theorem ribbon_scalar_eq_fullTwist_scalar {R : Type*} [CommRing R] (q v : Rˣ) (N : ℤ)
    (ribbonExp twistExp : List ℕ → ℤ)
    [hr : RibbonExponentFormula N ribbonExp] [ht : HeckeFullTwistFormula twistExp]
    [hv : QuantumHeckeVariableIdentified q v] (lam : List ℕ) :
    q ^ ribbonExp lam = v ^ twistExp lam * q ^ (N * (lam.sum : ℤ)) := by
  rw [ribbon_eq_fullTwist_add_size N ribbonExp twistExp lam, zpow_add, ← hv.q_eq_v]

end QOU.Nuclear
