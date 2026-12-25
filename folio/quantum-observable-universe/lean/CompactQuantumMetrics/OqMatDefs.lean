import Mathlib.Algebra.FreeAlgebra
import Mathlib.RingTheory.Congruence.Basic
import Mathlib.Algebra.RingQuot

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `O_q(M_n)`: generators and FRT relations (base for `O_q(SL_3)`)

`OqMat R q n` is the free `R`-algebra on `x i j` (`i j : Fin n`) modulo the FRT relations
(`i < k`, `j < l`):

* `x_ij x_il = q x_il x_ij`      (same row),
* `x_ij x_kj = q x_kj x_ij`      (same column),
* `x_ij x_kl = x_kl x_ij`        (`j > l`),
* `x_ij x_kl - x_kl x_ij = (q - q⁻¹) x_il x_kj`   (`j < l`).

For `n = 2` with `(a,b,c,d) = (x₀₀, x₀₁, x₁₀, x₁₁)` these are `ab = q ba`, `ac = q ca`,
`bc = cb`, `ad - da = (q - q⁻¹) bc`, the relations of `O_q(SU(2))` before the determinant.
This file only defines the algebra and its universal property; the quantum determinant and
the PBW basis are later steps (bean `qou-7l5v`).  No measured value enters.
-/

namespace QOU.AlgebraicSubstrate.OqMat

variable (R : Type*) [CommRing R] (q : Rˣ) (n : ℕ)

/-- Generator of the free algebra. -/
noncomputable def fx (i j : Fin n) : FreeAlgebra R (Fin n × Fin n) := FreeAlgebra.ι R (i, j)

/-- FRT relation, as a binary relation on the free algebra. -/
inductive Rel : FreeAlgebra R (Fin n × Fin n) → FreeAlgebra R (Fin n × Fin n) → Prop
  | row {i j l : Fin n} (h : j < l) :
      Rel (fx R n i j * fx R n i l) ((q : R) • (fx R n i l * fx R n i j))
  | col {i k j : Fin n} (h : i < k) :
      Rel (fx R n i j * fx R n k j) ((q : R) • (fx R n k j * fx R n i j))
  | anti {i k j l : Fin n} (hik : i < k) (h : l < j) :
      Rel (fx R n i j * fx R n k l) (fx R n k l * fx R n i j)
  | diag {i k j l : Fin n} (hik : i < k) (h : j < l) :
      Rel (fx R n i j * fx R n k l)
        (fx R n k l * fx R n i j + ((q : R) - ((q⁻¹ : Rˣ) : R)) • (fx R n i l * fx R n k j))

/-- The quantum matrix algebra `O_q(M_n)`. -/
def OqMat : Type _ := RingQuot (Rel R q n)

noncomputable instance : Ring (OqMat R q n) := inferInstanceAs (Ring (RingQuot (Rel R q n)))

noncomputable instance : Algebra R (OqMat R q n) :=
  inferInstanceAs (Algebra R (RingQuot (Rel R q n)))

/-- Generator `x i j` of `O_q(M_n)`. -/
noncomputable def x (i j : Fin n) : OqMat R q n := RingQuot.mkAlgHom R (Rel R q n) (fx R n i j)

variable {R q n}

theorem x_row {i j l : Fin n} (h : j < l) :
    x R q n i j * x R q n i l = (q : R) • (x R q n i l * x R q n i j) := by
  have := RingQuot.mkAlgHom_rel R (Rel.row (q := q) (R := R) (n := n) (i := i) h)
  simpa [x] using this

theorem x_col {i k j : Fin n} (h : i < k) :
    x R q n i j * x R q n k j = (q : R) • (x R q n k j * x R q n i j) := by
  have := RingQuot.mkAlgHom_rel R (Rel.col (q := q) (R := R) (n := n) (j := j) h)
  simpa [x] using this

theorem x_anti {i k j l : Fin n} (hik : i < k) (h : l < j) :
    x R q n i j * x R q n k l = x R q n k l * x R q n i j := by
  have := RingQuot.mkAlgHom_rel R (Rel.anti (q := q) (R := R) (n := n) hik h)
  simpa [x] using this

theorem x_diag {i k j l : Fin n} (hik : i < k) (h : j < l) :
    x R q n i j * x R q n k l =
      x R q n k l * x R q n i j + ((q : R) - ((q⁻¹ : Rˣ) : R)) • (x R q n i l * x R q n k j) := by
  have := RingQuot.mkAlgHom_rel R (Rel.diag (q := q) (R := R) (n := n) hik h)
  simpa [x] using this

/-- A matrix of elements of `B` satisfies the FRT relations. -/
structure IsFRT {B : Type*} [Ring B] [Algebra R B] (y : Fin n → Fin n → B) : Prop where
  row : ∀ {i j l : Fin n}, j < l → y i j * y i l = (q : R) • (y i l * y i j)
  col : ∀ {i k j : Fin n}, i < k → y i j * y k j = (q : R) • (y k j * y i j)
  anti : ∀ {i k j l : Fin n}, i < k → l < j → y i j * y k l = y k l * y i j
  diag : ∀ {i k j l : Fin n}, i < k → j < l →
    y i j * y k l = y k l * y i j + ((q : R) - ((q⁻¹ : Rˣ) : R)) • (y i l * y k j)

/-- Universal property: FRT matrices in `B` give algebra maps out of `O_q(M_n)`. -/
noncomputable def lift {B : Type*} [Ring B] [Algebra R B] (y : Fin n → Fin n → B)
    (hy : IsFRT (R := R) (q := q) y) : OqMat R q n →ₐ[R] B :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R (fun p : Fin n × Fin n => y p.1 p.2), by
    intro a b hab
    cases hab with
    | row h => simpa [fx] using hy.row h
    | col h => simpa [fx] using hy.col h
    | anti h1 h2 => simpa [fx] using hy.anti h1 h2
    | diag h1 h2 => simpa [fx] using hy.diag h1 h2⟩

theorem lift_x {B : Type*} [Ring B] [Algebra R B] (y : Fin n → Fin n → B)
    (hy : IsFRT (R := R) (q := q) y) (i j : Fin n) : lift y hy (x R q n i j) = y i j :=
  (RingQuot.liftAlgHom_mkAlgHom_apply R _ _ _).trans (by simp [fx])

end QOU.AlgebraicSubstrate.OqMat
#print axioms QOU.AlgebraicSubstrate.OqMat.lift_x
