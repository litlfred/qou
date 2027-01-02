/-
# The colour-tube factor 4 is a count of inner faces of one triangulation

The regular octahedron has vertices `0, 1` (the poles) and `2, 3, 4, 5` (the equator, in cyclic
order). Two triangulations with the same boundary:

* `polarCut`: the four tetrahedra around the polar chord `0–1`;
* `coneCut`: the eight tetrahedra joining a new centre vertex `6` to the eight faces.

An inner face is a triangle shared by two tetrahedra. The polar cut has 4 inner faces, the cone
cut has 12, and both have the same 8 boundary faces. A weight of the form
`(number of inner faces) * w_hinge` therefore depends on the triangulation, while the Turaev–Viro
state sum does not (Turaev–Viro 1992): the factor 4 is not a Turaev–Viro quantity.
-/
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.Card
import Mathlib.Tactic

namespace QOU.Nuclear.OctahedronTriangulationHinges

set_option maxRecDepth 20000

/-- The four tetrahedra around the polar chord `0–1`. -/
def polarCut : Finset (Finset (Fin 7)) :=
  {{0, 1, 2, 3}, {0, 1, 3, 4}, {0, 1, 4, 5}, {0, 1, 5, 2}}

/-- The eight tetrahedra from a centre vertex `6` to the faces of the octahedron. -/
def coneCut : Finset (Finset (Fin 7)) :=
  {{6, 0, 2, 3}, {6, 0, 3, 4}, {6, 0, 4, 5}, {6, 0, 5, 2},
   {6, 1, 2, 3}, {6, 1, 3, 4}, {6, 1, 4, 5}, {6, 1, 5, 2}}

/-- All triangles of the tetrahedra of `T`. -/
def faces (T : Finset (Finset (Fin 7))) : Finset (Finset (Fin 7)) :=
  T.biUnion fun t => t.powersetCard 3

/-- Number of tetrahedra of `T` that contain the triangle `f`. -/
def incidence (T : Finset (Finset (Fin 7))) (f : Finset (Fin 7)) : ℕ :=
  (T.filter fun t => f ⊆ t).card

/-- Inner faces: triangles shared by two tetrahedra. -/
def innerFaces (T : Finset (Finset (Fin 7))) : Finset (Finset (Fin 7)) :=
  (faces T).filter fun f => incidence T f = 2

/-- Boundary faces: triangles of exactly one tetrahedron. -/
def boundaryFaces (T : Finset (Finset (Fin 7))) : Finset (Finset (Fin 7)) :=
  (faces T).filter fun f => incidence T f = 1

/-- The eight faces of the octahedron. -/
def octFaces : Finset (Finset (Fin 7)) :=
  {{0, 2, 3}, {0, 3, 4}, {0, 4, 5}, {0, 5, 2}, {1, 2, 3}, {1, 3, 4}, {1, 4, 5}, {1, 5, 2}}

theorem polarCut_boundary : boundaryFaces polarCut = octFaces := by decide
theorem coneCut_boundary : boundaryFaces coneCut = octFaces := by decide

/-- Every triangle is a face of one or two tetrahedra (a closed pseudo-manifold with boundary). -/
theorem polarCut_incidence_le_two : ∀ f ∈ faces polarCut, incidence polarCut f ≤ 2 := by decide
theorem coneCut_incidence_le_two : ∀ f ∈ faces coneCut, incidence coneCut f ≤ 2 := by decide

theorem polarCut_inner_card : (innerFaces polarCut).card = 4 := by decide
theorem coneCut_inner_card : (innerFaces coneCut).card = 12 := by decide

/-- **Two triangulations of one octahedron, one boundary, different hinge counts.** A cell weight
`(inner faces) * w` is `4 w` on one and `12 w` on the other; it agrees on both only when `8 w = 0`. -/
theorem hinge_weight_depends_on_cut {R : Type*} [CommRing R] (w : R) :
    boundaryFaces polarCut = boundaryFaces coneCut ∧
    ((innerFaces polarCut).card : R) * w = 4 * w ∧
    ((innerFaces coneCut).card : R) * w = 12 * w ∧
    (((innerFaces polarCut).card : R) * w = ((innerFaces coneCut).card : R) * w ↔ 8 * w = 0) := by
  refine ⟨by rw [polarCut_boundary, coneCut_boundary], by rw [polarCut_inner_card]; norm_num,
    by rw [coneCut_inner_card]; norm_num, ?_⟩
  rw [polarCut_inner_card, coneCut_inner_card]
  push_cast
  constructor
  · intro h; linear_combination -h
  · intro h; linear_combination -h

end QOU.Nuclear.OctahedronTriangulationHinges
