/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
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
* **No overlap (proved).** These translates have pairwise disjoint interiors, which makes the
  configuration a packing (`no_overlap`). A plane separates any two of them: a plane parallel to
  a cell face when they are far apart, and otherwise one of eleven planes along the faces and
  edge pairs of the tetrahedra, checked in exact integer arithmetic for the `364` near pairs. The
  space-group part of Theorem 1 (`P1̄`) is not stated.

All arithmetic is exact over `ℚ`; the overlap statement uses real convex hulls of the same
rational points. No `sorry`, no axiom, no empirical value.
-/

set_option autoImplicit false

namespace QOU.MassTheory.TetrahedronDimerPacking

/-- Points of `ℚ³`. -/
abbrev V3 := Fin 3 → ℚ

/-- Build a vector in `ℚ³` from three coordinates. -/
def v3 (x y z : ℚ) : V3
  | 0 => x
  | 1 => y
  | _ => z

/-- Dimer vertices, Chen–Engel–Glotzer Definition 1, (1). -/
def o : V3 := v3 2 2 2
def p : V3 := v3 2 (-1) (-1)
def q : V3 := v3 (-1) 2 (-1)
def r : V3 := v3 (-1) (-1) 2
def s : V3 := v3 (-2) (-2) (-2)

/-- Squared Euclidean distance. -/
def sqDist (u v : V3) : ℚ := ∑ i, (u i - v i) ^ 2

/-- Scalar triple product (determinant) of three vectors in `ℚ³`. -/
def det3 (u v w : V3) : ℚ :=
  u 0 * (v 1 * w 2 - v 2 * w 1)
    - u 1 * (v 0 * w 2 - v 2 * w 0)
    + u 2 * (v 0 * w 1 - v 1 * w 0)

/-- Volume of the tetrahedron with vertices `x, y, z, w`: `|det[y−x, z−x, w−x]| / 6`. -/
def tetVolume (x y z w : V3) : ℚ := |det3 (y - x) (z - x) (w - x)| / 6

/-- All nine edges of the dimer have squared length `18`: `opqr` and `spqr` are regular. -/
theorem dimer_edges :
    sqDist o p = 18 ∧ sqDist o q = 18 ∧ sqDist o r = 18 ∧
    sqDist p q = 18 ∧ sqDist p r = 18 ∧ sqDist q r = 18 ∧
    sqDist s p = 18 ∧ sqDist s q = 18 ∧ sqDist s r = 18 := by
  simp only [sqDist, Fin.sum_univ_three, o, p, q, r, s, v3]
  norm_num

theorem tetVolume_opqr : tetVolume o p q r = 9 := by
  simp only [tetVolume, det3, Pi.sub_apply, o, p, q, r, v3]
  norm_num

theorem tetVolume_spqr : tetVolume s p q r = 9 := by
  simp only [tetVolume, det3, Pi.sub_apply, s, p, q, r, v3]
  norm_num

/-- Lattice vectors, Chen–Engel–Glotzer Theorem 1, (15). -/
def a : V3 := (3 / 320 : ℚ) • v3 290 107 (-7)
def b : V3 := (3 / 320 : ℚ) • v3 (-34) 277 135
def c : V3 := (3 / 320 : ℚ) • v3 94 (-83) 247

/-- Offset vector, Chen–Engel–Glotzer Theorem 1, (16). -/
def d : V3 := (1 / 320 : ℚ) • v3 38 5 (-25)

/-- Volume of a cell of `L₊ = ℤ(a+b) + ℤ(b+c) + ℤ(c+a)`, the quantity (11). -/
def cellVolume : ℚ := |det3 (a + b) (b + c) (c + a)|

theorem cellVolume_eq : cellVolume = 42039 / 1000 := by
  simp only [cellVolume, det3, Pi.add_apply, Pi.smul_apply, smul_eq_mul, a, b, c, v3]
  norm_num

/-- Packing fraction of four tetrahedra (one positive, one negative dimer) per cell. -/
def density : ℚ := (2 * tetVolume o p q r + 2 * tetVolume s p q r) / cellVolume

/-- Chen–Engel–Glotzer Theorem 1, its density: `4000/4671`. This is the arithmetic half of
Theorem 1; `no_overlap` below is the other half. -/
theorem density_eq : density = 4000 / 4671 := by
  rw [density, tetVolume_opqr, tetVolume_spqr, cellVolume_eq]; norm_num

/-! ## The packing -/

/-- `L₊ = {n_a a + n_b b + n_c c | n_a + n_b + n_c even}`. -/
def Lplus : Set V3 :=
  {x | ∃ na nb nc : ℤ, Even (na + nb + nc) ∧ x = (na : ℚ) • a + (nb : ℚ) • b + (nc : ℚ) • c}

/-- Helper listing the four vertices of a tetrahedron. -/
def tet4 (x y z w : V3) : Fin 4 → V3
  | 0 => x
  | 1 => y
  | 2 => z
  | _ => w

/-- The four tetrahedra of the motif: `opqr`, `spqr` (positive dimer at the origin), and their
negatives placed at the offset `d + a` (negative dimer). -/
def motif : Fin 4 → Fin 4 → V3
  | 0 => tet4 o p q r
  | 1 => tet4 s p q r
  | 2 => fun j => d + a - tet4 o p q r j
  | _ => fun j => d + a - tet4 s p q r j

/-- The tetrahedron `k` of the motif translated by `t`, as a closed subset of `ℝ³`. -/
def piece (k : Fin 4) (t : V3) : Set (Fin 3 → ℝ) :=
  convexHull ℝ (Set.range fun j : Fin 4 => fun i : Fin 3 => ((motif k j + t) i : ℝ))

/-! ### Disjoint interiors from a separating plane -/

/-- Dot product on `ℝ³`. -/
def dotR (w x : Fin 3 → ℝ) : ℝ := w 0 * x 0 + w 1 * x 1 + w 2 * x 2

theorem isLinearMap_dotR (w : Fin 3 → ℝ) : IsLinearMap ℝ (dotR w) :=
  ⟨fun x y => by simp only [dotR, Pi.add_apply]; ring,
    fun c x => by simp only [dotR, Pi.smul_apply, smul_eq_mul]; ring⟩

/-- If a plane weakly separates the vertices of two tetrahedra, their interiors are disjoint. -/
theorem disjoint_interior_of_separated (A B : Fin 4 → Fin 3 → ℝ) (w : Fin 3 → ℝ)
    (hw : 0 < dotR w w) (h : ∀ j j', dotR w (A j) ≤ dotR w (B j')) :
    Disjoint (interior (convexHull ℝ (Set.range A))) (interior (convexHull ℝ (Set.range B))) := by
  obtain ⟨m, hm⟩ := Finite.exists_max fun j => dotR w (A j)
  have hA : convexHull ℝ (Set.range A) ⊆ {x | dotR w x ≤ dotR w (A m)} :=
    convexHull_min (by rintro _ ⟨j, rfl⟩; exact hm j)
      (convex_halfSpace_le (isLinearMap_dotR w) _)
  have hB : convexHull ℝ (Set.range B) ⊆ {x | dotR w (A m) ≤ dotR w x} :=
    convexHull_min (by rintro _ ⟨j, rfl⟩; exact h m j)
      (convex_halfSpace_ge (isLinearMap_dotR w) _)
  rw [Set.disjoint_left]
  intro x hxA hxB
  have line : ∀ (e : ℝ) (S : Set (Fin 3 → ℝ)), x ∈ interior S →
      ∀ᶠ t : ℝ in nhds 0, x + (t * e) • w ∈ S := fun e S hx => by
    have hc : Continuous fun t : ℝ => x + (t * e) • w := by fun_prop
    exact hc.continuousAt.eventually_mem (by simpa using mem_interior_iff_mem_nhds.mp hx)
  obtain ⟨t, ⟨h1, h2⟩, ht⟩ := (((line 1 _ hxA).and (line (-1) _ hxB)).filter_mono
    (nhdsWithin_le_nhds (s := Set.Ioi 0))).and self_mem_nhdsWithin |>.exists
  have ht : 0 < t := ht
  have h1 := hA h1
  have h2 := hB h2
  have e : ∀ u : ℝ, dotR w (x + u • w) = dotR w x + u * dotR w w := fun u => by
    simp only [dotR, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  simp only [Set.mem_setOf_eq, e] at h1 h2
  nlinarith [mul_pos ht hw]

/-! ### The configuration in integers

All coordinates are multiplied by `320`. -/

/-- Integer points. -/
abbrev Z3 := ℤ × ℤ × ℤ

def dotZ (u v : Z3) : ℤ := u.1 * v.1 + u.2.1 * v.2.1 + u.2.2 * v.2.2

/-- A dimer tetrahedron: its first vertex, then the shared face `p q r`. -/
def dimerZ (x : ℤ) : Fin 4 → Z3
  | 0 => (x, x, x)
  | 1 => (640, -320, -320)
  | 2 => (-320, 640, -320)
  | _ => (-320, -320, 640)

/-- `320 • (d + a) - v`. -/
def flipZ (v : Z3) : Z3 := (908 - v.1, 326 - v.2.1, -46 - v.2.2)

/-- `320 • motif`. -/
def motifZ : Fin 4 → Fin 4 → Z3
  | 0 => dimerZ 640
  | 1 => dimerZ (-640)
  | 2 => fun j => flipZ (dimerZ 640 j)
  | _ => fun j => flipZ (dimerZ (-640) j)

/-- `320 • (x a + y b + z c)`. -/
def latZ (x y z : ℤ) : Z3 :=
  (870 * x - 102 * y + 282 * z, 321 * x + 831 * y - 249 * z, -21 * x + 405 * y + 741 * z)

/-- The plane normal `f` separates piece `k`, moved by `l`, from piece `k'`, on either side. -/
def Sep (f : Z3) (k k' : Fin 4) (l : Z3) : Prop :=
  (∀ j j', dotZ f (motifZ k j) + dotZ f l ≤ dotZ f (motifZ k' j')) ∨
    ∀ j j', dotZ f (motifZ k' j') ≤ dotZ f (motifZ k j) + dotZ f l

instance (f : Z3) (k k' : Fin 4) (l : Z3) : Decidable (Sep f k k' l) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Normals that settle every near pair: faces and edge pairs of the two tetrahedra. -/
def normals : List Z3 :=
  [(1, 0, 0), (1, 1, 1), (1, 1, -1), (1, -5, 1), (5, -1, -1), (1, -1, -3), (1, -1, 1),
    (1, 1, -5), (1, -1, -1), (1, 3, -1), (3, -1, 1)]

/-- The `364` near pairs, each separated by one of the eleven normals (exact arithmetic). -/
theorem near_separated : ∀ (k k' : Fin 4) (x : Fin 5) (y z : Fin 3),
    ((x : ℤ) - 2 + (y - 1) + (z - 1)) % 2 = 0 → (k ≠ k' ∨ x ≠ 2 ∨ y ≠ 1 ∨ z ≠ 1) →
      ∃ f ∈ normals, Sep f k k' (latZ (x - 2) (y - 1) (z - 1)) := by
  decide +kernel

/-- Normals of the three pairs of cell faces; each reads off one lattice coordinate. -/
def na : Z3 := (9953, 2636, -2902)
def nb : Z3 := (-359, 1004, 474)
def nc : Z3 := (8, -19, 41)

theorem spread : ∀ k k' j j' : Fin 4,
    |dotZ na (motifZ k j) - dotZ na (motifZ k' j')| ≤ 3 * 9566208 ∧
    |dotZ nb (motifZ k j) - dotZ nb (motifZ k' j')| ≤ 2 * 1062912 ∧
    |dotZ nc (motifZ k j) - dotZ nc (motifZ k' j')| ≤ 2 * 37368 := by
  decide +kernel

theorem sep_of_far {f : Z3} {k k' : Fin 4} {l : Z3} {D n m : ℤ} (hD : 0 < D)
    (hl : dotZ f l = D * n) (hn : m ≤ |n|)
    (hs : ∀ j j', |dotZ f (motifZ k j) - dotZ f (motifZ k' j')| ≤ m * D) : Sep f k k' l := by
  rcases le_abs.mp hn with h | h
  · refine Or.inr fun j j' => ?_
    have := abs_le.mp (hs j j'); nlinarith [mul_le_mul_of_nonneg_right h hD.le]
  · refine Or.inl fun j j' => ?_
    have := abs_le.mp (hs j j'); nlinarith [mul_le_mul_of_nonneg_right h hD.le]

/-- Any two different pieces are separated by a plane with a nonzero integer normal. -/
theorem exists_sep (k k' : Fin 4) (x y z : ℤ) (he : Even (x + y + z))
    (hne : k ≠ k' ∨ x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0) :
    ∃ f : Z3, 0 < dotZ f f ∧ Sep f k k' (latZ x y z) := by
  by_cases hx : 3 ≤ |x|
  · exact ⟨na, by decide, sep_of_far (D := 9566208) (by norm_num)
      (by simp only [dotZ, na, latZ]; ring) hx fun j j' => (spread k k' j j').1⟩
  by_cases hy : 2 ≤ |y|
  · exact ⟨nb, by decide, sep_of_far (D := 1062912) (by norm_num)
      (by simp only [dotZ, nb, latZ]; ring) hy fun j j' => (spread k k' j j').2.1⟩
  by_cases hz : 2 ≤ |z|
  · exact ⟨nc, by decide, sep_of_far (D := 37368) (by norm_num)
      (by simp only [dotZ, nc, latZ]; ring) hz fun j j' => (spread k k' j j').2.2⟩
  have hx := abs_lt.mp (not_le.mp hx)
  have hy := abs_lt.mp (not_le.mp hy)
  have hz := abs_lt.mp (not_le.mp hz)
  obtain ⟨X, hX⟩ : ∃ X : Fin 5, (X : ℤ) = x + 2 := ⟨⟨(x + 2).toNat, by omega⟩, by simp; omega⟩
  obtain ⟨Y, hY⟩ : ∃ Y : Fin 3, (Y : ℤ) = y + 1 := ⟨⟨(y + 1).toNat, by omega⟩, by simp; omega⟩
  obtain ⟨Z, hZ⟩ : ∃ Z : Fin 3, (Z : ℤ) = z + 1 := ⟨⟨(z + 1).toNat, by omega⟩, by simp; omega⟩
  have hne' : k ≠ k' ∨ X ≠ 2 ∨ Y ≠ 1 ∨ Z ≠ 1 := by
    refine hne.imp_right fun h => ?_
    by_contra hc
    push_neg at hc
    obtain ⟨rfl, rfl, rfl⟩ := hc
    norm_num at hX hY hZ
    omega
  obtain ⟨f, hf, hs⟩ := near_separated k k' X Y Z (by rw [hX, hY, hZ]; have := he.two_dvd; omega) hne'
  refine ⟨f, ?_, by simpa [hX, hY, hZ] using hs⟩
  have : ∀ f ∈ normals, 0 < dotZ f f := by decide
  exact this f hf

/-! ### Theorem 1 -/

/-- An integer point as a real vector. -/
def toR (v : Z3) : Fin 3 → ℝ
  | 0 => v.1
  | 1 => v.2.1
  | _ => v.2.2

theorem motif_eq (k j : Fin 4) (i : Fin 3) :
    ((motif k j i : ℚ) : ℝ) = toR (motifZ k j) i / 320 := by
  fin_cases k <;> fin_cases j <;> fin_cases i <;>
    norm_num [motif, motifZ, toR, tet4, dimerZ, flipZ, o, p, q, r, s, a, d, v3]

theorem lattice_eq (x y z : ℤ) (i : Fin 3) :
    ((((x : ℚ) • a + (y : ℚ) • b + (z : ℚ) • c) i : ℚ) : ℝ) = toR (latZ x y z) i / 320 := by
  fin_cases i <;> simp [toR, latZ, a, b, c, v3] <;> ring

/-- Chen–Engel–Glotzer Theorem 1, its packing claim: distinct translates of the motif's
tetrahedra by `L₊` have disjoint interiors. Two pieces that differ by a lattice vector outside a
small box are separated by a plane parallel to a cell face; the `364` remaining pairs are
separated by planes along faces or edge pairs of the tetrahedra. -/
theorem no_overlap (k k' : Fin 4) (t t' : V3) (ht : t ∈ Lplus) (ht' : t' ∈ Lplus)
    (hne : (k, t) ≠ (k', t')) :
    Disjoint (interior (piece k t)) (interior (piece k' t')) := by
  obtain ⟨x, y, z, he, rfl⟩ := ht
  obtain ⟨x', y', z', he', rfl⟩ := ht'
  have hne' : k ≠ k' ∨ x - x' ≠ 0 ∨ y - y' ≠ 0 ∨ z - z' ≠ 0 := by
    by_contra hc
    push_neg at hc
    obtain ⟨rfl, h1, h2, h3⟩ := hc
    obtain rfl := sub_eq_zero.mp h1
    obtain rfl := sub_eq_zero.mp h2
    obtain rfl := sub_eq_zero.mp h3
    exact hne rfl
  obtain ⟨f, hf, hs⟩ := exists_sep k k' (x - x') (y - y') (z - z')
    (by have := he.sub he'; convert this using 1; ring) hne'
  have val : ∀ (g : Z3) (l : Fin 4) (u v w : ℤ) (j : Fin 4),
      dotR (toR g) (fun i => (((motif l j + ((u : ℚ) • a + (v : ℚ) • b + (w : ℚ) • c)) i : ℚ) : ℝ))
        = ((dotZ g (motifZ l j) + dotZ g (latZ u v w) : ℤ) : ℝ) / 320 := by
    intro g l u v w j
    simp only [dotR, Pi.add_apply (motif l j), Rat.cast_add, motif_eq, lattice_eq]
    simp only [toR, dotZ]
    push_cast
    ring
  have hsub : dotZ f (latZ (x - x') (y - y') (z - z'))
      = dotZ f (latZ x y z) - dotZ f (latZ x' y' z') := by
    simp only [dotZ, latZ]; ring
  have hpos : 0 < dotR (toR f) (toR f) := by
    have : dotR (toR f) (toR f) = (dotZ f f : ℤ) := by simp [dotR, toR, dotZ]
    rw [this]; exact_mod_cast hf
  rcases hs with h | h
  · refine disjoint_interior_of_separated _ _ (toR f) hpos fun j j' => ?_
    rw [val, val, div_le_div_iff_of_pos_right (by norm_num)]
    have := h j j'; exact_mod_cast (by omega)
  · refine (disjoint_interior_of_separated _ _ (toR f) hpos fun j' j => ?_).symm
    rw [val, val, div_le_div_iff_of_pos_right (by norm_num)]
    have := h j j'; exact_mod_cast (by omega)

/-- **Chen–Engel–Glotzer Theorem 1**: the double dimer configuration is a packing, and its
density is `4000/4671`.
Cited result: arxiv-1001.0586v3#theorem:1 -/
theorem chen_engel_glotzer_theorem1 :
    (∀ (k k' : Fin 4) (t t' : V3), t ∈ Lplus → t' ∈ Lplus → (k, t) ≠ (k', t') →
      Disjoint (interior (piece k t)) (interior (piece k' t'))) ∧ density = 4000 / 4671 :=
  ⟨no_overlap, density_eq⟩

end QOU.MassTheory.TetrahedronDimerPacking
