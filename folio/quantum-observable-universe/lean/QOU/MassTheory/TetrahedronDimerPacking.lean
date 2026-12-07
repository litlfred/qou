/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Analysis.Convex.Hull
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic

/-!
# The Chen–Engel–Glotzer double dimer packing of regular tetrahedra: exact data

Source: E. R. Chen, M. Engel and S. C. Glotzer, *Dense crystalline dimer packings of regular
tetrahedra*, Discrete Comput. Geom. 44 (2010), Definition 1 (dimer vertices (1)), Theorem 1
(lattice vectors (15), offset (16)) and the cell volume (11)
(https://arxiv.org/abs/1001.0586). Only the stated data are used; the source is not
reproduced.

Human statement (semantic equivalent).
* **Dimer (proved).** The points `o = (2,2,2)`, `p = (2,−1,−1)`, `q = (−1,2,−1)`,
  `r = (−1,−1,2)`, `s = (−2,−2,−2)` span two regular tetrahedra `opqr` and `spqr` sharing the
  face `pqr`: all nine edges have squared length `18`, and each tetrahedron has volume `9`.
* **Density (proved).** With the lattice vectors `a, b, c` of (15), the cell of the lattice
  `L₊` spanned by `a+b, b+c, c+a` has volume `|det[a+b, b+c, c+a]| = 42039/1000`, so four
  tetrahedra per cell (one positive and one negative dimer) fill the fraction
  `4·9 / (42039/1000) = 4000/4671` of space.
* **No overlap (named hypothesis).** That these translates have pairwise disjoint interiors,
  which makes the configuration a packing, is the geometric content of Theorem 1. The source
  proves it; here it is the hypothesis `CEGNoOverlap`, not yet proved. The space-group part of
  Theorem 1 (`P1̄`) is not stated.

All arithmetic is exact over `ℚ`; the overlap statement uses real convex hulls of the same
rational points. No `sorry`, no axiom, no empirical value.
-/

set_option autoImplicit false

namespace QOU.MassTheory.TetrahedronDimerPacking

open Matrix

/-- Points of `ℚ³`. -/
abbrev V3 := Fin 3 → ℚ

/-- Dimer vertices, Chen–Engel–Glotzer Definition 1, (1). -/
def o : V3 := ![2, 2, 2]
def p : V3 := ![2, -1, -1]
def q : V3 := ![-1, 2, -1]
def r : V3 := ![-1, -1, 2]
def s : V3 := ![-2, -2, -2]

/-- Squared Euclidean distance. -/
def sqDist (u v : V3) : ℚ := ∑ i, (u i - v i) ^ 2

/-- Determinant of three row vectors. -/
def det3 (u v w : V3) : ℚ := (Matrix.of ![u, v, w]).det

/-- Volume of the tetrahedron with vertices `x, y, z, w`: `|det[y−x, z−x, w−x]| / 6`. -/
def tetVolume (x y z w : V3) : ℚ := |det3 (y - x) (z - x) (w - x)| / 6

/-- All nine edges of the dimer have squared length `18`: `opqr` and `spqr` are regular. -/
theorem dimer_edges :
    sqDist o p = 18 ∧ sqDist o q = 18 ∧ sqDist o r = 18 ∧
    sqDist p q = 18 ∧ sqDist p r = 18 ∧ sqDist q r = 18 ∧
    sqDist s p = 18 ∧ sqDist s q = 18 ∧ sqDist s r = 18 := by
  simp only [sqDist, Fin.sum_univ_three, o, p, q, r, s]
  simp [Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail]
  norm_num [abs_of_nonneg, abs_of_nonpos]

theorem tetVolume_opqr : tetVolume o p q r = 9 := by
  simp only [tetVolume, det3, Matrix.det_fin_three, o, p, q, r]
  simp [Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail]
  norm_num [abs_of_nonneg, abs_of_nonpos]

theorem tetVolume_spqr : tetVolume s p q r = 9 := by
  simp only [tetVolume, det3, Matrix.det_fin_three, s, p, q, r]
  simp [Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail]
  norm_num [abs_of_nonneg, abs_of_nonpos]

/-- Lattice vectors, Chen–Engel–Glotzer Theorem 1, (15). -/
def a : V3 := (3 / 320 : ℚ) • ![290, 107, -7]
def b : V3 := (3 / 320 : ℚ) • ![-34, 277, 135]
def c : V3 := (3 / 320 : ℚ) • ![94, -83, 247]

/-- Offset vector, Chen–Engel–Glotzer Theorem 1, (16). -/
def d : V3 := (1 / 320 : ℚ) • ![38, 5, -25]

/-- Volume of a cell of `L₊ = ℤ(a+b) + ℤ(b+c) + ℤ(c+a)`, the quantity (11). -/
def cellVolume : ℚ := |det3 (a + b) (b + c) (c + a)|

theorem cellVolume_eq : cellVolume = 42039 / 1000 := by
  simp only [cellVolume, det3, Matrix.det_fin_three, a, b, c]
  simp [Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail]
  norm_num [abs_of_nonneg, abs_of_nonpos]

/-- Packing fraction of four tetrahedra (one positive, one negative dimer) per cell. -/
def density : ℚ := (2 * tetVolume o p q r + 2 * tetVolume s p q r) / cellVolume

/-- Chen–Engel–Glotzer Theorem 1, its density: `4000/4671`. This is the arithmetic half of
Theorem 1; the claim node is linked from the named hypothesis `CEGNoOverlap` below, which
carries the other half. -/
theorem density_eq : density = 4000 / 4671 := by
  rw [density, tetVolume_opqr, tetVolume_spqr, cellVolume_eq]; norm_num

/-! ## The non-overlap statement (named hypothesis) -/

/-- `L₊ = {n_a a + n_b b + n_c c | n_a + n_b + n_c even}`. -/
def Lplus : Set V3 :=
  {x | ∃ na nb nc : ℤ, Even (na + nb + nc) ∧ x = (na : ℚ) • a + (nb : ℚ) • b + (nc : ℚ) • c}

/-- The four tetrahedra of the motif: `opqr`, `spqr` (positive dimer at the origin), and their
negatives placed at the offset `d + a` (negative dimer). -/
def motif : Fin 4 → Fin 4 → V3
  | 0 => ![o, p, q, r]
  | 1 => ![s, p, q, r]
  | 2 => fun j => d + a - ![o, p, q, r] j
  | 3 => fun j => d + a - ![s, p, q, r] j

/-- The tetrahedron `k` of the motif translated by `t`, as a closed subset of `ℝ³`. -/
def piece (k : Fin 4) (t : V3) : Set (Fin 3 → ℝ) :=
  convexHull ℝ (Set.range fun j : Fin 4 => fun i : Fin 3 => ((motif k j + t) i : ℝ))

/-- Chen–Engel–Glotzer Theorem 1, its packing claim: distinct translates of the motif's
tetrahedra by `L₊` have disjoint interiors. Stated until proved.
Cited result: arxiv-1001.0586v3#theorem:1 -/
class CEGNoOverlap : Prop where
  disjoint : ∀ (k k' : Fin 4) (t t' : V3), t ∈ Lplus → t' ∈ Lplus → (k, t) ≠ (k', t') →
    Disjoint (interior (piece k t)) (interior (piece k' t'))

/-- Chen–Engel–Glotzer Theorem 1, from the named hypothesis: the double dimer configuration
is a packing, and its density is `4000/4671`. -/
theorem chen_engel_glotzer_theorem1 [h : CEGNoOverlap] :
    (∀ (k k' : Fin 4) (t t' : V3), t ∈ Lplus → t' ∈ Lplus → (k, t) ≠ (k', t') →
      Disjoint (interior (piece k t)) (interior (piece k' t'))) ∧ density = 4000 / 4671 :=
  ⟨h.disjoint, density_eq⟩

end QOU.MassTheory.TetrahedronDimerPacking
