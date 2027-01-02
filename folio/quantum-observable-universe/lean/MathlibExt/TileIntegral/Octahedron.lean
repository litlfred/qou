import MathlibExt.TileIntegral.Regions
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Abel

/-!
# The regions of a diagram are edges of octahedra

At a crossing put an octahedron with the equator `A B C D` and the poles `E`, `F`, one on each strand. Cut it into five tetrahedra:
`A B C D` in the middle, `A B C E` and `A C D E` at one pole, `A B D F` and `B C D F` at the other. The edges of the equator belong to the
regions: `AB` below, `BC` on the right, `CD` above, `DA` on the left. Give the five tetrahedra the shapes of the five tiles.

* `tet`, `tet_faces`: the five tetrahedra as ordered quadruples. The six inner faces are glued with opposite orientation.
* `corners`: the product of the corners round each of the fourteen edges. It is `1` at the two inner edges `AC` and `BD`, and at an edge of
  the equator it is the factor of its region.
* `regions_iff_edges`: **the region equations say that the corners round the edge of every region multiply to one.** A crossing of sign
  `-1` is the mirror image, and there every corner is inverted.
* `run_eq_one`: at the eight edges of the poles the products are quotients of a quantity of the incoming and of the outgoing arc. Along a
  strand, from one change of level to the next, they multiply to one for every choice of the region values.

So the region equations are all the gluing equations that are left. Which edges are identified when the octahedra of a diagram are
glued, and that the result is the complement of the link and two points, is topology, and it is cited.

-- Ref: [cho2013] Cho, Optimistic limits of colored Jones polynomials and complex volumes of hyperbolic links, arXiv:1303.3701.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.TileIntegral.Octahedron

variable {R : Type*} [CommRing R]

/-- The vertices. -/
inductive V | A | B | C | D | E | F
  deriving DecidableEq

open V

/-- **The five tetrahedra.** -/
def tet : Fin 5 → Fin 4 → V := ![![A, C, B, E], ![B, D, A, F], ![A, C, D, B], ![A, C, E, D], ![B, D, F, C]]

/-- The face of a quadruple opposite to the vertex `i`, with the orientation of the boundary. -/
def face (t : Fin 4 → V) : Fin 4 → V × V × V :=
  ![(t 1, t 2, t 3), (t 0, t 3, t 2), (t 0, t 1, t 3), (t 0, t 2, t 1)]

/-- The same oriented triangle. -/
def SameFace (f g : V × V × V) : Prop := g = f ∨ g = (f.2.1, f.2.2, f.1) ∨ g = (f.2.2, f.1, f.2.1)

instance (f g : V × V × V) : Decidable (SameFace f g) := by unfold SameFace; infer_instance

/-- The reversed triangle. -/
def rev (f : V × V × V) : V × V × V := (f.1, f.2.2, f.2.1)

/-- **The inner faces are glued with opposite orientation**: each face of the middle tetrahedron is a reversed face of one of the
other four, and these meet in pairs in the two faces `ACE` and `BDF`. -/
theorem tet_faces : (∀ i, ∃ t, t ≠ 2 ∧ ∃ j, SameFace (face (tet 2) i) (rev (face (tet t) j))) ∧
    (∃ i j, SameFace (face (tet 0) i) (rev (face (tet 3) j))) ∧ ∃ i j, SameFace (face (tet 1) i) (rev (face (tet 4) j)) := by decide

/-- A shape: a unit `z` with `1 - z` a unit. -/
structure Shape (R : Type*) [CommRing R] where
  /-- the shape -/
  z : Rˣ
  /-- `1 - z` -/
  z' : Rˣ
  h : 1 - (z : R) = z'

/-- The inverse shape. -/
def Shape.inv (s : Shape R) : Shape R where
  z := s.z⁻¹
  z' := -(s.z' / s.z)
  h := by
    rw [div_eq_mul_inv]; push_cast
    linear_combination (-((s.z⁻¹ : Rˣ) : R)) * s.h - s.z.mul_inv

/-- **The corners of a tetrahedron** with the vertices `0 1 2 3`: `z` at `01` and `23`, `1/(1 - z)` at `02` and `13`, `1 - 1/z` at `03` and `12`. -/
def corner (s : Shape R) : Fin 4 → Fin 4 → Rˣ :=
  ![![1, s.z, s.z'⁻¹, -(s.z' / s.z)], ![1, 1, -(s.z' / s.z), s.z'⁻¹], ![1, 1, 1, s.z], ![1, 1, 1, 1]]

/-- The third corner is `1 - 1/z`. -/
theorem corner_three (s : Shape R) : ((corner s 0 3 : Rˣ) : R) = 1 - ((s.z⁻¹ : Rˣ) : R) := s.inv.h.symm

/-- **The shapes of the five tiles at a crossing**: the upright tiles are turned to `1/u`, the others have `v`. -/
def shape (e : Corner R) : Fin 5 → Shape R :=
  ![Shape.inv ⟨e.u 0, e.u' 0, e.one_sub_u 0⟩, Shape.inv ⟨e.u 1, e.u' 1, e.one_sub_u 1⟩, Shape.inv ⟨e.u 2, e.u' 2, e.one_sub_u 2⟩,
    ⟨e.v 0, e.v' 0, e.one_sub_v 0⟩, ⟨e.v 1, e.v' 1, e.one_sub_v 1⟩]

/-- **The product of the corners round an edge** of the octahedron. -/
def around (e : Corner R) (x y : V) : Rˣ :=
  ∏ t, ∏ i, ∏ j, if i < j ∧ (tet t i = x ∧ tet t j = y ∨ tet t i = y ∧ tet t j = x) then corner (shape e t) i j else 1

variable (e : Corner R)

/-- The corners that meet at each edge. -/
theorem around_eq :
    around e A C = corner (shape e 0) 0 1 * corner (shape e 2) 0 1 * corner (shape e 3) 0 1 ∧
    around e B D = corner (shape e 1) 0 1 * corner (shape e 2) 2 3 * corner (shape e 4) 0 1 ∧
    around e A B = corner (shape e 0) 0 2 * corner (shape e 1) 0 2 * corner (shape e 2) 0 3 ∧
    around e B C = corner (shape e 0) 1 2 * corner (shape e 2) 1 3 * corner (shape e 4) 0 3 ∧
    around e C D = corner (shape e 2) 1 2 * corner (shape e 3) 1 3 * corner (shape e 4) 1 3 ∧
    around e D A = corner (shape e 1) 1 2 * corner (shape e 2) 0 2 * corner (shape e 3) 0 3 ∧
    around e A E = corner (shape e 0) 0 3 * corner (shape e 3) 0 2 ∧
    around e C E = corner (shape e 0) 1 3 * corner (shape e 3) 1 2 ∧
    around e B E = corner (shape e 0) 2 3 ∧ around e D E = corner (shape e 3) 2 3 ∧
    around e A F = corner (shape e 1) 2 3 ∧ around e C F = corner (shape e 4) 2 3 ∧
    around e B F = corner (shape e 1) 0 3 * corner (shape e 4) 0 2 ∧
    around e D F = corner (shape e 1) 1 3 * corner (shape e 4) 1 2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp (decide := true) only [around, tet, Fin.prod_univ_five, Fin.prod_univ_four, ite_true, ite_false, mul_one, one_mul]

variable {e}

theorem ab {G : Type*} [CommGroup G] {a b : G} (h : Additive.ofMul a = Additive.ofMul b) : a = b := h

/-- The corners in terms of the regions, for meridians one. -/
theorem corners (h1 : e.y₁ = 1) (h2 : e.y₂ = 1) :
    around e A C = 1 ∧ around e B D = 1 ∧
    around e A B = e.x / (e.br * e.bl) ∧ around e C D = e.x / (e.lt * e.rt) ∧
    around e B C = e.br * e.rt / e.x ∧ around e D A = e.bl * e.lt / e.x ∧
    around e A E = (e.br / e.wb) / (e.lt / e.wl) ∧ around e C E = (e.lt / e.wt) / (e.br / e.wr) ∧
    around e B E = e.wb / e.wr ∧ around e D E = e.wt / e.wl ∧
    around e A F = e.wb / e.wl ∧ around e C F = e.wt / e.wr ∧
    around e B F = (e.bl / e.wb) / (e.rt / e.wr) ∧ around e D F = (e.rt / e.wt) / (e.bl / e.wl) := by
  obtain ⟨a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14⟩ := around_eq e
  rw [a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14]
  simp only [corner, shape, Shape.inv, Corner.u, Corner.u', Corner.v, Corner.v', h1, h2, Matrix.cons_val, one_mul, div_eq_mul_inv, mul_inv_rev,
    inv_inv, neg_mul, mul_neg, neg_neg, inv_neg]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    first
    | trivial
    | (refine ab (G := Rˣ) ?_; simp only [ofMul_mul, ofMul_inv, ofMul_one]; abel)

/-- **Along a strand the corners telescope.** `a i` and `b i` are the values of the regions on the two sides of the arc `i`, and `d i` is
their difference. The strand changes its level at the two ends of the run and passes `n` crossings on one level in between. -/
theorem run_eq_one (a b d : ℕ → Rˣ) (n : ℕ) :
    a 0 / b 0 * (∏ i ∈ range n, (d i / a i) / (d (i + 1) / a (i + 1)) * ((d (i + 1) / b (i + 1)) / (d i / b i))) * (b n / a n) = 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [prod_range_succ]
    rw [← ih]
    refine ab (G := Rˣ) ?_
    simp only [div_eq_mul_inv, ofMul_mul, ofMul_inv]
    abel

/-- The corners at the edge of the region `r`, for a crossing of a diagram. -/
def regionEdge {κ : Type*} [DecidableEq κ] (c : Crossing κ) (e : Corner R) (r : κ) : Rˣ :=
  ((if r = c.top then around e C D else 1) * (if r = c.bot then around e A B else 1) *
    (if r = c.rgt then around e B C else 1) * (if r = c.lft then around e D A else 1)) ^ (c.s : ℤ)

/-- **The region equations are the edge equations of the octahedra.** -/
theorem regions_iff_edges {κ χ : Type*} [Fintype χ] [DecidableEq κ] {c : χ → Crossing κ} {w : κ → Rˣ} (h : Good (R := R) c w) :
    (∀ r, ∏ x, (c x).regNum (fun r => (w r : R)) r = ∏ x, (c x).regDen (fun r => (w r : R)) r) ↔
      ∀ r, ∏ x, regionEdge (c x) (h.corner x) r = 1 := by
  refine forall_congr' fun r => ?_
  simp only [h.num, h.den, ← Units.coe_prod, Units.val_inj]
  rw [← div_eq_one, ← prod_div_distrib]
  rw [prod_congr rfl fun x _ => ?_]
  obtain ⟨-, -, h1, h2, h3, h4, -⟩ := corners (e := h.corner x) rfl rfl
  rw [regionEdge, h1, h2, h3, h4, ← rest_single _ _ rfl rfl, rest_single' _ _ rfl rfl]
  rcases Int.units_eq_one_or (c x).s with hs | hs
  · simp [hs]
  · have h2 : ¬ ((-1 : ℤˣ) = 1) := by decide
    simp [hs, h2]

end MathlibExt.TileIntegral.Octahedron
