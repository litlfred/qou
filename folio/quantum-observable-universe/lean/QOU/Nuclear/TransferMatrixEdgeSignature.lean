import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# What a per-generator transfer matrix can see of an edge change

Ref: [leitner2026] appendix "Mass and binding algorithms", blocks `tm-general-form`,
`tm-knot-pairs`, `tm-interactions`; mass-theory block `transfer-matrix-identities`.

Every crossing transfer matrix of the appendix has the form
`T(c, d) = [[c·h + d, c], [c, d]]`, `h = q − q⁻¹`, with `(c, d) = (1, 0)` for `T_pp`,
`(1, −h/2)` for `T_mix` and `(1, −h)` for `T_nn`. We prove, over any commutative ring with
`q` a unit:

* `T_eq_smul` — `T(c, d) = c • T_pp + d • 1`: every transfer matrix lies in the span of
  `T_pp` and the identity (it is the image of `c·σ + d` in the regular representation of
  `H₂(q)`).
* `T_comm` — so all transfer matrices commute.
* `T_mulVec_plus`, `T_mulVec_minus` — they share the eigenvectors `(q, 1)` and `(1, −q)`,
  with eigenvalues `c·q + d` and `d − c·q⁻¹` (the characters of `c·σ + d` on the two
  one-dimensional blocks of `H₂(q)`).
* `T_nn_mul_T_pp` — `T_nn = T_pp⁻¹`: the nn crossing is the inverse crossing.
* `typeChange_eq_smul_one` — a change of crossing type at fixed `c` is `(d' − d) • 1`.

Consequence used by the operator dictionary (`docs/audits/2026-12-03-nuclear-operator-dictionary.md`):
a single-crossing edge change is seen by a transfer matrix only as a shift of the two
eigenvalues; no eigenvector ever moves. Effects that depend on the order of crossings on
different generators, or on two adjacent generators at once, live in the
two-dimensional block of `H₃(q)` and are not visible here (probe
`computations/probes/nuclear_operator_dictionary/`).

No measured value enters.
-/

namespace QOU.Nuclear.TransferMatrixEdgeSignature

open Matrix

variable {R : Type*} [CommRing R]

/-- `h = q − q⁻¹`. -/
def hq (q : Rˣ) : R := (q : R) - ((q⁻¹ : Rˣ) : R)

/-- The general crossing transfer matrix `T(c, d)`. -/
def T (q : Rˣ) (c d : R) : Matrix (Fin 2) (Fin 2) R :=
  !![c * hq q + d, c; c, d]

/-- `T_pp = T(1, 0)`. -/
def Tpp (q : Rˣ) : Matrix (Fin 2) (Fin 2) R := T q 1 0

/-- `T_nn = T(1, −h)`. -/
def Tnn (q : Rˣ) : Matrix (Fin 2) (Fin 2) R := T q 1 (-hq q)

theorem T_eq_smul (q : Rˣ) (c d : R) :
    T q c d = c • Tpp q + d • (1 : Matrix (Fin 2) (Fin 2) R) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [T, Tpp]

theorem T_comm (q : Rˣ) (c d c' d' : R) :
    T q c d * T q c' d' = T q c' d' * T q c d := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [T, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

theorem T_mulVec_plus (q : Rˣ) (c d : R) :
    T q c d *ᵥ ![(q : R), 1] = (c * q + d) • ![(q : R), 1] := by
  have hq1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  ext i
  fin_cases i <;> simp [T, hq, mulVec, dotProduct, Fin.sum_univ_two] <;>
    first
    | ring1
    | linear_combination (-c) * hq1

theorem T_mulVec_minus (q : Rˣ) (c d : R) :
    T q c d *ᵥ ![1, -(q : R)] = (d - c * ((q⁻¹ : Rˣ) : R)) • ![1, -(q : R)] := by
  have hq1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  ext i
  fin_cases i <;> simp [T, hq, mulVec, dotProduct, Fin.sum_univ_two] <;>
    first
    | ring1
    | linear_combination (-c) * hq1

theorem T_nn_mul_T_pp (q : Rˣ) : Tnn q * Tpp q = (1 : Matrix (Fin 2) (Fin 2) R) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Tnn, Tpp, T, hq, Matrix.mul_apply, Fin.sum_univ_two]

theorem typeChange_eq_smul_one (q : Rˣ) (c d d' : R) :
    T q c d' - T q c d = (d' - d) • (1 : Matrix (Fin 2) (Fin 2) R) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [T]

end QOU.Nuclear.TransferMatrixEdgeSignature
