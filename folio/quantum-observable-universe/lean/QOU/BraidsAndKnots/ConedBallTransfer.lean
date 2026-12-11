import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Notation

/-!
# The growing q-ball: prism shells, the glued-ball transfer, and 3D midpoint leakage

Item (d) of bean `qou-g2ph` (Architecture 1: onion shells plus the cell-centroid tower of
`QOU.QTetrahedron.StellarTetrahedron`). Pure combinatorics and exact rational linear algebra;
the physical reading is speculative and stays out of this file.

1. **Prism staircase.** A surface triangle `a < b < c` extruded to the next shell splits into
   `[a,b,c,c'] , [a,b,b',c'] , [a,a',b',c']` (primes on the outer layer). On each vertical wall
   `{x, y}` with `x < y` the diagonal is `x — y'`, never `x' — y` (`staircase_wall_diagonal`), so
   the diagonal depends only on the wall: two triangles sharing an edge induce the same diagonal,
   and the shell needs no new vertex.
2. **Symmetric gluing halves the conductance.** Let `S` be the Kron reduction of a ball onto its
   centre `0` and one boundary face `{1, 2, 3}` (symmetric, rows summing to zero). Glue two copies
   along the face by the identity. Then potentials `1` at one centre, `0` at the other and `1/2`
   on the face satisfy Kirchhoff's law at every face vertex, and the current leaving the first
   centre is `S₀₀ / 2` (`symmetric_glue`). So the centre-to-centre resistance is `2 / S₀₀`.
   The same holds whichever orientation the identification has, so the Kirchhoff transfer does
   not see handedness; chirality enters only through the twist
   (`QOU.QTetrahedron.ChiralTransfer.vacuum_odd_pos`).
3. **The coned icosahedron.** With unit conductances on the 30 rim edges and 12 spokes, the
   reduction onto the centre and face `(0, 2, 1)` has `S₀₀ = 217/30` (`coned_icosahedron_reduction`,
   an exact certificate `LII · X = LIK`, `S = LKK − LIKᵀ X`). Two such balls glued on a face have
   centre-to-centre resistance `60/217`.
4. **3D face-midpoint (1 → 8) refinement leaks.** Two unit tetrahedra `abcp`, `abcq` sharing `abc`,
   each red-refined (all 6 edge midpoints, octahedron cut along the `ab`–`cd` diagonal). Eliminating
   the 9 midpoints couples the non-adjacent apexes `p`, `q` by `−289/1386` (`red_refinement_leak`).
   This is the 3D form of `QOU.QTetrahedron.ChiralPatch.midpoint_leak`: shape-regular refinement
   is not Kron-exact, and the cell-centroid tower, which is, is not shape-regular.
-/

namespace QOU.QTetrahedron.ConedBall

/-! ## 1. Prism staircase -/

/-- A vertex on the inner (`false`) or outer (`true`) shell. -/
abbrev PV := ℕ × Bool

/-- The three tetrahedra of the prism over `a < b < c`. -/
def prismTets (a b c : ℕ) : List (List PV) :=
  [[(a, false), (b, false), (c, false), (c, true)],
   [(a, false), (b, false), (b, true), (c, true)],
   [(a, false), (a, true), (b, true), (c, true)]]

/-- Whether `u — v` is an edge of the prism triangulation. -/
def isEdge (a b c : ℕ) (u v : PV) : Bool :=
  (prismTets a b c).any fun t => t.contains u && t.contains v && u != v

/-- **The wall diagonal is `x — y'`.** -/
theorem staircase_wall_diagonal :
    ∀ a b c : Fin 7, a < b → b < c →
      ∀ p ∈ [(a.val, b.val), (a.val, c.val), (b.val, c.val)],
        isEdge a b c (p.1, false) (p.2, true) = true ∧
          isEdge a b c (p.1, true) (p.2, false) = false := by
  decide

/-! ## 2. Symmetric gluing -/

variable {K : Type*} [CommRing K]

/-- **Gluing two copies on a face by the identity halves the conductance.** Here `2` is a unit
and `1/2` is `Ring.inverse 2`. -/
theorem symmetric_glue (S : Matrix (Fin 4) (Fin 4) K) (hrow : ∀ i, ∑ j, S i j = 0)
    (h2 : IsUnit (2 : K)) :
    (∀ i : Fin 4, i ≠ 0 →
        S i 0 * 1 + S i 0 * 0 + 2 * ∑ j : Fin 3, S i j.succ * Ring.inverse 2 = 0) ∧
      S 0 0 * 1 + ∑ j : Fin 3, S 0 j.succ * Ring.inverse 2 = S 0 0 * Ring.inverse 2 := by
  have hI : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
  have key : ∀ i, ∑ j : Fin 3, S i j.succ = -S i 0 := by
    intro i; have := hrow i; rw [Fin.sum_univ_succ] at this; linear_combination this
  refine ⟨fun i _ => ?_, ?_⟩
  · rw [← Finset.sum_mul, key]; linear_combination (-S i 0) * hI
  · rw [← Finset.sum_mul, key]; linear_combination (-S 0 0) * hI

/-! ## 3. The coned icosahedron -/

/-- Interior block: the 9 icosahedron vertices off the face `(0, 2, 1)`. -/
def LII : Matrix (Fin 9) (Fin 9) ℚ :=
  !![6, 0, 0, 0, -1, -1, -1, 0, -1;
    0, 6, 0, -1, 0, -1, -1, -1, 0;
    0, 0, 6, -1, -1, 0, 0, -1, -1;
    0, -1, -1, 6, 0, 0, 0, -1, 0;
    -1, 0, -1, 0, 6, 0, 0, 0, -1;
    -1, -1, 0, 0, 0, 6, -1, 0, 0;
    -1, -1, 0, 0, 0, -1, 6, -1, -1;
    0, -1, -1, -1, 0, 0, -1, 6, -1;
    -1, 0, -1, 0, -1, 0, -1, -1, 6]

/-- Coupling to the kept vertices (centre, 0, 2, 1). -/
def LIK : Matrix (Fin 9) (Fin 4) ℚ :=
  !![-1, 0, 0, -1; -1, 0, -1, 0; -1, -1, 0, 0; -1, -1, -1, 0; -1, -1, 0, -1;
    -1, 0, -1, -1; -1, 0, 0, 0; -1, 0, 0, 0; -1, 0, 0, 0]

def LKK : Matrix (Fin 4) (Fin 4) ℚ :=
  !![12, -1, -1, -1; -1, 6, -1, -1; -1, -1, 6, -1; -1, -1, -1, 6]

def X : Matrix (Fin 9) (Fin 4) ℚ :=
  !![-47/90, -263/2970, -263/2970, -893/2970;
    -47/90, -263/2970, -893/2970, -263/2970;
    -47/90, -893/2970, -263/2970, -263/2970;
    -4/9, -76/297, -76/297, -13/297;
    -4/9, -76/297, -13/297, -76/297;
    -4/9, -13/297, -76/297, -76/297;
    -28/45, -127/1485, -217/1485, -217/1485;
    -28/45, -217/1485, -217/1485, -127/1485;
    -28/45, -217/1485, -127/1485, -217/1485]

def Sico : Matrix (Fin 4) (Fin 4) ℚ :=
  !![217/30, -217/90, -217/90, -217/90;
    -217/90, 15407/2970, -4123/2970, -4123/2970;
    -217/90, -4123/2970, 15407/2970, -4123/2970;
    -217/90, -4123/2970, -4123/2970, 15407/2970]

set_option maxHeartbeats 4000000 in
/-- **The Kron reduction of the coned icosahedron onto its centre and one face.** -/
theorem coned_icosahedron_reduction : LII * X = LIK ∧ LKK - LIK.transpose * X = Sico := by
  constructor
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [LII, X, LIK, Matrix.mul_apply, Fin.sum_univ_succ]
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [X, LIK, LKK, Sico, Matrix.mul_apply, Fin.sum_univ_succ]

/-- **Two coned icosahedra glued on a face: centre-to-centre resistance `60/217`.** -/
theorem coned_icosahedron_glued : 2 / Sico 0 0 = 60 / 217 := by
  simp [Sico]; norm_num

/-! ## 4. 3D midpoint leakage -/

/-- Midpoint block, order `m_ab, m_ac, m_ap, m_aq, m_bc, m_bp, m_bq, m_cp, m_cq`. -/
def MII : Matrix (Fin 9) (Fin 9) ℚ :=
  !![10, -1, -1, -1, -1, -1, -1, -1, -1;
    -1, 8, -1, -1, -1, 0, 0, -1, -1;
    -1, -1, 6, 0, 0, -1, 0, -1, 0;
    -1, -1, 0, 6, 0, 0, -1, 0, -1;
    -1, -1, 0, 0, 8, -1, -1, -1, -1;
    -1, 0, -1, 0, -1, 6, 0, -1, 0;
    -1, 0, 0, -1, -1, 0, 6, 0, -1;
    -1, -1, -1, 0, -1, -1, 0, 7, 0;
    -1, -1, 0, -1, -1, 0, -1, 0, 7]

def MIq : Fin 9 → ℚ := ![0, 0, 0, -1, 0, 0, -1, 0, -1]
def MpI : Fin 9 → ℚ := ![0, 0, -1, 0, 0, -1, 0, -1, 0]
def xq : Fin 9 → ℚ :=
  ![-3/22, -173/1386, -31/462, -13/42, -173/1386, -31/462, -13/42, -103/1386, -397/1386]

/-- **Red (1 → 8) refinement leaks between the apexes of two face-sharing tetrahedra.** -/
theorem red_refinement_leak : MII.mulVec xq = MIq ∧ (0 : ℚ) - MpI ⬝ᵥ xq = -289 / 1386 := by
  refine ⟨?_, ?_⟩
  · ext i; fin_cases i <;>
      simp [MII, xq, MIq, Matrix.mulVec, dotProduct, Fin.sum_univ_succ] <;> norm_num
  · simp [MpI, xq, dotProduct, Fin.sum_univ_succ]; norm_num

end QOU.QTetrahedron.ConedBall
