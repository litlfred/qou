import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# The Gram matrix of a tetrahedron

`mat x d` is the symmetric `4 × 4` matrix with `d` on the diagonal and the six numbers `x` outside
it; the entry `i j` is `x e` for the edge `e` in which the faces `i` and `j` meet. For the cosines
`x` of the dihedral angles, `mat (-x) 1` is the Gram matrix of the normals of the faces, `gcof x` its
matrix of cofactors and `gdet x` its determinant.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedChain

variable {R : Type*} [CommRing R]

/-- The symmetric matrix with the entries `x` in the order of the edges, as in `edgeFaces`. -/
def mat (x : Fin 6 → R) (d : R) : Fin 4 → Fin 4 → R :=
  ![![d, x 3, x 4, x 5], ![x 3, d, x 2, x 1], ![x 4, x 2, d, x 0], ![x 5, x 1, x 0, d]]

/-- The edge that joins the vertices `i` and `j`. -/
def ev : Fin 4 → Fin 4 → Fin 6 := ![![0, 0, 1, 2], ![0, 0, 5, 4], ![1, 5, 0, 3], ![2, 4, 3, 0]]

/-- The cofactors of `mat (-x) 1`. -/
def gcof (x : Fin 6 → R) : Fin 4 → Fin 4 → R :=
  ![![1 - x 2 ^ 2 - x 1 ^ 2 - x 0 ^ 2 - 2 * x 2 * x 1 * x 0,
      (x 4 + x 0 * x 5) * (x 2 + x 0 * x 1) + (1 - x 0 ^ 2) * (x 5 * x 1 + x 3),
      (x 3 + x 1 * x 5) * (x 2 + x 1 * x 0) + (1 - x 1 ^ 2) * (x 5 * x 0 + x 4),
      (x 3 + x 2 * x 4) * (x 1 + x 2 * x 0) + (1 - x 2 ^ 2) * (x 4 * x 0 + x 5)],
    ![(x 4 + x 0 * x 5) * (x 2 + x 0 * x 1) + (1 - x 0 ^ 2) * (x 5 * x 1 + x 3),
      1 - x 4 ^ 2 - x 5 ^ 2 - x 0 ^ 2 - 2 * x 4 * x 5 * x 0,
      (x 3 + x 5 * x 1) * (x 4 + x 5 * x 0) + (1 - x 5 ^ 2) * (x 1 * x 0 + x 2),
      (x 3 + x 4 * x 2) * (x 5 + x 4 * x 0) + (1 - x 4 ^ 2) * (x 2 * x 0 + x 1)],
    ![(x 3 + x 1 * x 5) * (x 2 + x 1 * x 0) + (1 - x 1 ^ 2) * (x 5 * x 0 + x 4),
      (x 3 + x 5 * x 1) * (x 4 + x 5 * x 0) + (1 - x 5 ^ 2) * (x 1 * x 0 + x 2),
      1 - x 3 ^ 2 - x 5 ^ 2 - x 1 ^ 2 - 2 * x 3 * x 5 * x 1,
      (x 4 + x 3 * x 2) * (x 5 + x 3 * x 1) + (1 - x 3 ^ 2) * (x 2 * x 1 + x 0)],
    ![(x 3 + x 2 * x 4) * (x 1 + x 2 * x 0) + (1 - x 2 ^ 2) * (x 4 * x 0 + x 5),
      (x 3 + x 4 * x 2) * (x 5 + x 4 * x 0) + (1 - x 4 ^ 2) * (x 2 * x 0 + x 1),
      (x 4 + x 3 * x 2) * (x 5 + x 3 * x 1) + (1 - x 3 ^ 2) * (x 2 * x 1 + x 0),
      1 - x 3 ^ 2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2]]

/-- The determinant of `mat (-x) 1`. -/
def gdet (x : Fin 6 → R) : R :=
  x 0 ^ 2*x 3 ^ 2 - x 0 ^ 2 - 2*x 0*x 1*x 2 - 2*x 0*x 1*x 3*x 4 - 2*x 0*x 2*x 3*x 5 - 2*x 0*x
    4*x 5 + x 1 ^ 2*x 4 ^ 2 - x 1 ^ 2 - 2*x 1*x 2*x 4*x 5 - 2*x 1*x 3*x 5 + x 2 ^ 2*x 5 ^ 2 -
    x 2 ^ 2 - 2*x 2*x 3*x 4 - x 3 ^ 2 - x 4 ^ 2 - x 5 ^ 2 + 1

theorem gcof_symm (x : Fin 6 → R) (i j : Fin 4) : gcof x i j = gcof x j i := by
  fin_cases i <;> fin_cases j <;> rfl

omit [CommRing R] in
theorem mat_symm (x : Fin 6 → R) (d : R) (i j : Fin 4) : mat x d i j = mat x d j i := by
  fin_cases i <;> fin_cases j <;> rfl

/-- The cofactors give the inverse matrix. -/
theorem sum_gcof_mul (x : Fin 6 → R) (i k : Fin 4) :
    ∑ j, gcof x i j * mat x (-1) j k = if i = k then -gdet x else 0 := by
  rw [Fin.sum_univ_four]
  fin_cases i <;> fin_cases k
  · show (1 - x 2 ^ 2 - x 1 ^ 2 - x 0 ^ 2 - 2 * x 2 * x 1 * x 0) * (-1) + ((x 4 + x 0 * x 5) *
    (x 2 + x 0 * x 1) + (1 - x 0 ^ 2) * (x 5 * x 1 + x 3)) * x 3 + ((x 3 + x 1 * x 5) * (x 2 + x
    1 * x 0) + (1 - x 1 ^ 2) * (x 5 * x 0 + x 4)) * x 4 + ((x 3 + x 2 * x 4) * (x 1 + x 2 * x 0)
    + (1 - x 2 ^ 2) * (x 4 * x 0 + x 5)) * x 5 = -gdet x
    unfold gdet; ring
  · show (1 - x 2 ^ 2 - x 1 ^ 2 - x 0 ^ 2 - 2 * x 2 * x 1 * x 0) * x 3 + ((x 4 + x 0 * x 5) * (x
    2 + x 0 * x 1) + (1 - x 0 ^ 2) * (x 5 * x 1 + x 3)) * (-1) + ((x 3 + x 1 * x 5) * (x 2 + x 1
    * x 0) + (1 - x 1 ^ 2) * (x 5 * x 0 + x 4)) * x 2 + ((x 3 + x 2 * x 4) * (x 1 + x 2 * x 0) +
    (1 - x 2 ^ 2) * (x 4 * x 0 + x 5)) * x 1 = 0
    ring
  · show (1 - x 2 ^ 2 - x 1 ^ 2 - x 0 ^ 2 - 2 * x 2 * x 1 * x 0) * x 4 + ((x 4 + x 0 * x 5) * (x
    2 + x 0 * x 1) + (1 - x 0 ^ 2) * (x 5 * x 1 + x 3)) * x 2 + ((x 3 + x 1 * x 5) * (x 2 + x 1
    * x 0) + (1 - x 1 ^ 2) * (x 5 * x 0 + x 4)) * (-1) + ((x 3 + x 2 * x 4) * (x 1 + x 2 * x 0)
    + (1 - x 2 ^ 2) * (x 4 * x 0 + x 5)) * x 0 = 0
    ring
  · show (1 - x 2 ^ 2 - x 1 ^ 2 - x 0 ^ 2 - 2 * x 2 * x 1 * x 0) * x 5 + ((x 4 + x 0 * x 5) * (x
    2 + x 0 * x 1) + (1 - x 0 ^ 2) * (x 5 * x 1 + x 3)) * x 1 + ((x 3 + x 1 * x 5) * (x 2 + x 1
    * x 0) + (1 - x 1 ^ 2) * (x 5 * x 0 + x 4)) * x 0 + ((x 3 + x 2 * x 4) * (x 1 + x 2 * x 0) +
    (1 - x 2 ^ 2) * (x 4 * x 0 + x 5)) * (-1) = 0
    ring
  · show ((x 4 + x 0 * x 5) * (x 2 + x 0 * x 1) + (1 - x 0 ^ 2) * (x 5 * x 1 + x 3)) * (-1) + (1
    - x 4 ^ 2 - x 5 ^ 2 - x 0 ^ 2 - 2 * x 4 * x 5 * x 0) * x 3 + ((x 3 + x 5 * x 1) * (x 4 + x 5
    * x 0) + (1 - x 5 ^ 2) * (x 1 * x 0 + x 2)) * x 4 + ((x 3 + x 4 * x 2) * (x 5 + x 4 * x 0) +
    (1 - x 4 ^ 2) * (x 2 * x 0 + x 1)) * x 5 = 0
    ring
  · show ((x 4 + x 0 * x 5) * (x 2 + x 0 * x 1) + (1 - x 0 ^ 2) * (x 5 * x 1 + x 3)) * x 3 + (1
    - x 4 ^ 2 - x 5 ^ 2 - x 0 ^ 2 - 2 * x 4 * x 5 * x 0) * (-1) + ((x 3 + x 5 * x 1) * (x 4 + x
    5 * x 0) + (1 - x 5 ^ 2) * (x 1 * x 0 + x 2)) * x 2 + ((x 3 + x 4 * x 2) * (x 5 + x 4 * x 0)
    + (1 - x 4 ^ 2) * (x 2 * x 0 + x 1)) * x 1 = -gdet x
    unfold gdet; ring
  · show ((x 4 + x 0 * x 5) * (x 2 + x 0 * x 1) + (1 - x 0 ^ 2) * (x 5 * x 1 + x 3)) * x 4 + (1
    - x 4 ^ 2 - x 5 ^ 2 - x 0 ^ 2 - 2 * x 4 * x 5 * x 0) * x 2 + ((x 3 + x 5 * x 1) * (x 4 + x 5
    * x 0) + (1 - x 5 ^ 2) * (x 1 * x 0 + x 2)) * (-1) + ((x 3 + x 4 * x 2) * (x 5 + x 4 * x 0)
    + (1 - x 4 ^ 2) * (x 2 * x 0 + x 1)) * x 0 = 0
    ring
  · show ((x 4 + x 0 * x 5) * (x 2 + x 0 * x 1) + (1 - x 0 ^ 2) * (x 5 * x 1 + x 3)) * x 5 + (1
    - x 4 ^ 2 - x 5 ^ 2 - x 0 ^ 2 - 2 * x 4 * x 5 * x 0) * x 1 + ((x 3 + x 5 * x 1) * (x 4 + x 5
    * x 0) + (1 - x 5 ^ 2) * (x 1 * x 0 + x 2)) * x 0 + ((x 3 + x 4 * x 2) * (x 5 + x 4 * x 0) +
    (1 - x 4 ^ 2) * (x 2 * x 0 + x 1)) * (-1) = 0
    ring
  · show ((x 3 + x 1 * x 5) * (x 2 + x 1 * x 0) + (1 - x 1 ^ 2) * (x 5 * x 0 + x 4)) * (-1) +
    ((x 3 + x 5 * x 1) * (x 4 + x 5 * x 0) + (1 - x 5 ^ 2) * (x 1 * x 0 + x 2)) * x 3 + (1 - x 3
    ^ 2 - x 5 ^ 2 - x 1 ^ 2 - 2 * x 3 * x 5 * x 1) * x 4 + ((x 4 + x 3 * x 2) * (x 5 + x 3 * x
    1) + (1 - x 3 ^ 2) * (x 2 * x 1 + x 0)) * x 5 = 0
    ring
  · show ((x 3 + x 1 * x 5) * (x 2 + x 1 * x 0) + (1 - x 1 ^ 2) * (x 5 * x 0 + x 4)) * x 3 + ((x
    3 + x 5 * x 1) * (x 4 + x 5 * x 0) + (1 - x 5 ^ 2) * (x 1 * x 0 + x 2)) * (-1) + (1 - x 3 ^
    2 - x 5 ^ 2 - x 1 ^ 2 - 2 * x 3 * x 5 * x 1) * x 2 + ((x 4 + x 3 * x 2) * (x 5 + x 3 * x 1)
    + (1 - x 3 ^ 2) * (x 2 * x 1 + x 0)) * x 1 = 0
    ring
  · show ((x 3 + x 1 * x 5) * (x 2 + x 1 * x 0) + (1 - x 1 ^ 2) * (x 5 * x 0 + x 4)) * x 4 + ((x
    3 + x 5 * x 1) * (x 4 + x 5 * x 0) + (1 - x 5 ^ 2) * (x 1 * x 0 + x 2)) * x 2 + (1 - x 3 ^ 2
    - x 5 ^ 2 - x 1 ^ 2 - 2 * x 3 * x 5 * x 1) * (-1) + ((x 4 + x 3 * x 2) * (x 5 + x 3 * x 1) +
    (1 - x 3 ^ 2) * (x 2 * x 1 + x 0)) * x 0 = -gdet x
    unfold gdet; ring
  · show ((x 3 + x 1 * x 5) * (x 2 + x 1 * x 0) + (1 - x 1 ^ 2) * (x 5 * x 0 + x 4)) * x 5 + ((x
    3 + x 5 * x 1) * (x 4 + x 5 * x 0) + (1 - x 5 ^ 2) * (x 1 * x 0 + x 2)) * x 1 + (1 - x 3 ^ 2
    - x 5 ^ 2 - x 1 ^ 2 - 2 * x 3 * x 5 * x 1) * x 0 + ((x 4 + x 3 * x 2) * (x 5 + x 3 * x 1) +
    (1 - x 3 ^ 2) * (x 2 * x 1 + x 0)) * (-1) = 0
    ring
  · show ((x 3 + x 2 * x 4) * (x 1 + x 2 * x 0) + (1 - x 2 ^ 2) * (x 4 * x 0 + x 5)) * (-1) +
    ((x 3 + x 4 * x 2) * (x 5 + x 4 * x 0) + (1 - x 4 ^ 2) * (x 2 * x 0 + x 1)) * x 3 + ((x 4 +
    x 3 * x 2) * (x 5 + x 3 * x 1) + (1 - x 3 ^ 2) * (x 2 * x 1 + x 0)) * x 4 + (1 - x 3 ^ 2 - x
    4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2) * x 5 = 0
    ring
  · show ((x 3 + x 2 * x 4) * (x 1 + x 2 * x 0) + (1 - x 2 ^ 2) * (x 4 * x 0 + x 5)) * x 3 + ((x
    3 + x 4 * x 2) * (x 5 + x 4 * x 0) + (1 - x 4 ^ 2) * (x 2 * x 0 + x 1)) * (-1) + ((x 4 + x 3
    * x 2) * (x 5 + x 3 * x 1) + (1 - x 3 ^ 2) * (x 2 * x 1 + x 0)) * x 2 + (1 - x 3 ^ 2 - x 4 ^
    2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2) * x 1 = 0
    ring
  · show ((x 3 + x 2 * x 4) * (x 1 + x 2 * x 0) + (1 - x 2 ^ 2) * (x 4 * x 0 + x 5)) * x 4 + ((x
    3 + x 4 * x 2) * (x 5 + x 4 * x 0) + (1 - x 4 ^ 2) * (x 2 * x 0 + x 1)) * x 2 + ((x 4 + x 3
    * x 2) * (x 5 + x 3 * x 1) + (1 - x 3 ^ 2) * (x 2 * x 1 + x 0)) * (-1) + (1 - x 3 ^ 2 - x 4
    ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2) * x 0 = 0
    ring
  · show ((x 3 + x 2 * x 4) * (x 1 + x 2 * x 0) + (1 - x 2 ^ 2) * (x 4 * x 0 + x 5)) * x 5 + ((x
    3 + x 4 * x 2) * (x 5 + x 4 * x 0) + (1 - x 4 ^ 2) * (x 2 * x 0 + x 1)) * x 1 + ((x 4 + x 3
    * x 2) * (x 5 + x 3 * x 1) + (1 - x 3 ^ 2) * (x 2 * x 1 + x 0)) * x 0 + (1 - x 3 ^ 2 - x 4 ^
    2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2) * (-1) = -gdet x
    unfold gdet; ring

/-- **Jacobi's identity** for a `2 × 2` minor of the matrix of cofactors. -/
theorem gcof_jacobi (x : Fin 6 → R) {i j : Fin 4} (h : i ≠ j) :
    gcof x i i * gcof x j j - gcof x i j ^ 2 = gdet x * (1 - x (ev i j) ^ 2) := by
  fin_cases i <;> fin_cases j
  · exact absurd rfl h
  · show (1 - x 2 ^ 2 - x 1 ^ 2 - x 0 ^ 2 - 2 * x 2 * x 1 * x 0) * (1 - x 4 ^ 2 - x 5 ^ 2 - x 0
    ^ 2 - 2 * x 4 * x 5 * x 0) - ((x 4 + x 0 * x 5) * (x 2 + x 0 * x 1) + (1 - x 0 ^ 2) * (x 5 *
    x 1 + x 3)) ^ 2 = gdet x * (1 - x 0 ^ 2)
    unfold gdet; ring
  · show (1 - x 2 ^ 2 - x 1 ^ 2 - x 0 ^ 2 - 2 * x 2 * x 1 * x 0) * (1 - x 3 ^ 2 - x 5 ^ 2 - x 1
    ^ 2 - 2 * x 3 * x 5 * x 1) - ((x 3 + x 1 * x 5) * (x 2 + x 1 * x 0) + (1 - x 1 ^ 2) * (x 5 *
    x 0 + x 4)) ^ 2 = gdet x * (1 - x 1 ^ 2)
    unfold gdet; ring
  · show (1 - x 2 ^ 2 - x 1 ^ 2 - x 0 ^ 2 - 2 * x 2 * x 1 * x 0) * (1 - x 3 ^ 2 - x 4 ^ 2 - x 2
    ^ 2 - 2 * x 3 * x 4 * x 2) - ((x 3 + x 2 * x 4) * (x 1 + x 2 * x 0) + (1 - x 2 ^ 2) * (x 4 *
    x 0 + x 5)) ^ 2 = gdet x * (1 - x 2 ^ 2)
    unfold gdet; ring
  · show (1 - x 4 ^ 2 - x 5 ^ 2 - x 0 ^ 2 - 2 * x 4 * x 5 * x 0) * (1 - x 2 ^ 2 - x 1 ^ 2 - x 0
    ^ 2 - 2 * x 2 * x 1 * x 0) - ((x 4 + x 0 * x 5) * (x 2 + x 0 * x 1) + (1 - x 0 ^ 2) * (x 5 *
    x 1 + x 3)) ^ 2 = gdet x * (1 - x 0 ^ 2)
    unfold gdet; ring
  · exact absurd rfl h
  · show (1 - x 4 ^ 2 - x 5 ^ 2 - x 0 ^ 2 - 2 * x 4 * x 5 * x 0) * (1 - x 3 ^ 2 - x 5 ^ 2 - x 1
    ^ 2 - 2 * x 3 * x 5 * x 1) - ((x 3 + x 5 * x 1) * (x 4 + x 5 * x 0) + (1 - x 5 ^ 2) * (x 1 *
    x 0 + x 2)) ^ 2 = gdet x * (1 - x 5 ^ 2)
    unfold gdet; ring
  · show (1 - x 4 ^ 2 - x 5 ^ 2 - x 0 ^ 2 - 2 * x 4 * x 5 * x 0) * (1 - x 3 ^ 2 - x 4 ^ 2 - x 2
    ^ 2 - 2 * x 3 * x 4 * x 2) - ((x 3 + x 4 * x 2) * (x 5 + x 4 * x 0) + (1 - x 4 ^ 2) * (x 2 *
    x 0 + x 1)) ^ 2 = gdet x * (1 - x 4 ^ 2)
    unfold gdet; ring
  · show (1 - x 3 ^ 2 - x 5 ^ 2 - x 1 ^ 2 - 2 * x 3 * x 5 * x 1) * (1 - x 2 ^ 2 - x 1 ^ 2 - x 0
    ^ 2 - 2 * x 2 * x 1 * x 0) - ((x 3 + x 1 * x 5) * (x 2 + x 1 * x 0) + (1 - x 1 ^ 2) * (x 5 *
    x 0 + x 4)) ^ 2 = gdet x * (1 - x 1 ^ 2)
    unfold gdet; ring
  · show (1 - x 3 ^ 2 - x 5 ^ 2 - x 1 ^ 2 - 2 * x 3 * x 5 * x 1) * (1 - x 4 ^ 2 - x 5 ^ 2 - x 0
    ^ 2 - 2 * x 4 * x 5 * x 0) - ((x 3 + x 5 * x 1) * (x 4 + x 5 * x 0) + (1 - x 5 ^ 2) * (x 1 *
    x 0 + x 2)) ^ 2 = gdet x * (1 - x 5 ^ 2)
    unfold gdet; ring
  · exact absurd rfl h
  · show (1 - x 3 ^ 2 - x 5 ^ 2 - x 1 ^ 2 - 2 * x 3 * x 5 * x 1) * (1 - x 3 ^ 2 - x 4 ^ 2 - x 2
    ^ 2 - 2 * x 3 * x 4 * x 2) - ((x 4 + x 3 * x 2) * (x 5 + x 3 * x 1) + (1 - x 3 ^ 2) * (x 2 *
    x 1 + x 0)) ^ 2 = gdet x * (1 - x 3 ^ 2)
    unfold gdet; ring
  · show (1 - x 3 ^ 2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2) * (1 - x 2 ^ 2 - x 1 ^ 2 - x 0
    ^ 2 - 2 * x 2 * x 1 * x 0) - ((x 3 + x 2 * x 4) * (x 1 + x 2 * x 0) + (1 - x 2 ^ 2) * (x 4 *
    x 0 + x 5)) ^ 2 = gdet x * (1 - x 2 ^ 2)
    unfold gdet; ring
  · show (1 - x 3 ^ 2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2) * (1 - x 4 ^ 2 - x 5 ^ 2 - x 0
    ^ 2 - 2 * x 4 * x 5 * x 0) - ((x 3 + x 4 * x 2) * (x 5 + x 4 * x 0) + (1 - x 4 ^ 2) * (x 2 *
    x 0 + x 1)) ^ 2 = gdet x * (1 - x 4 ^ 2)
    unfold gdet; ring
  · show (1 - x 3 ^ 2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2) * (1 - x 3 ^ 2 - x 5 ^ 2 - x 1
    ^ 2 - 2 * x 3 * x 5 * x 1) - ((x 4 + x 3 * x 2) * (x 5 + x 3 * x 1) + (1 - x 3 ^ 2) * (x 2 *
    x 1 + x 0)) ^ 2 = gdet x * (1 - x 3 ^ 2)
    unfold gdet; ring
  · exact absurd rfl h

/-- A `2 × 2` minor with one common index. -/
theorem gcof_minor (x : Fin 6 → R) :
    gcof x 1 2 * gcof x 3 3 - gcof x 1 3 * gcof x 3 2 = gdet x * (x 2 + x 3 * x 4) := by
  show ((x 3 + x 5 * x 1) * (x 4 + x 5 * x 0) + (1 - x 5 ^ 2) * (x 1 * x 0 + x 2)) * (1 - x 3 ^
    2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2) - ((x 3 + x 4 * x 2) * (x 5 + x 4 * x 0) + (1 -
    x 4 ^ 2) * (x 2 * x 0 + x 1)) * ((x 4 + x 3 * x 2) * (x 5 + x 3 * x 1) + (1 - x 3 ^ 2) * (x
    2 * x 1 + x 0)) = gdet x * (x 2 + x 3 * x 4)
  unfold gdet; ring

end QOU.HyperbolicVolume.TruncatedChain
