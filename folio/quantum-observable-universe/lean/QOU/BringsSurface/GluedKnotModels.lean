import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import QOU.BringsSurface.GluedSphereKnotsTransfer

/-!
# Two knot models for glued q-spheres

Bean `qou-g2ph`, item K, both models (owner, 21:17Z). Determinants of alternating links are
spanning-tree counts of a Tait graph, and the determinant is a link invariant with value `1` on
the unknot (both standard, cited). Pure combinatorics.

**Model A: every edge of the glued boundary triangulation is a crossing** (the alternating medial
diagram). Two glued icosahedra: `ico_glued_m1` gives 7 components and `ico_glued_m2` gives 6.
Two tetrahedra glued on one face give a 1-component, 9-crossing knot
(`GluedSphere.bipyramid_knot`) of determinant 75 (`bipyramid_det`, the spanning trees of the
5-vertex bipyramid graph): already prime and knotted at one shared facet (Menasco, cited).

**Model B: crossings only on edges strictly inside the shared patch.** A disk patch of `m`
triangles with `i` interior vertices has `m − 1 + i` interior edges (`patch_interior_edges`):
none for one facet, one hinge for two. So:
* one facet: no crossing at all; the glued curves are crossingless on a sphere, hence an unlink
  (Schönflies, cited). Two unknots stay unknotted.
* two facets: one hinge, one twist region. The crossing convention matters (Gemini check,
  21:22Z). With twist weight `w` (half-twists) on the single hinge the closure is the `(2, w)`
  torus link, whose Tait graph is the `w`-cycle with determinant `w`: `w = 1` the unknot
  (`unknot_det`), `w = 2` the Hopf link (`hopf_det`, 2 components), `w = 3` the trefoil
  (`trefoil_det`). So the trefoil needs weight `σ³` on the hinge; one crossing per hinge is
  not enough.
* with 0/1 crossings per interior edge instead, the trefoil needs at least 3 interior edges in
  one twist region, i.e. `m ≥ 4` facets in a strip (`strip_interior_edges`).
* two twist regions (weights 2 and 2): the closure `[2, 2]` has Tait graph a triangle with one
  edge doubled, determinant 5 (`figure_eight_det`), the figure-eight knot.

Determinant `1` does not prove unknottedness and determinant `> 1` proves knottedness or
linkedness; the identifications of the closures as named links are standard (cited).
-/

namespace QOU.Brings.KnotModels

open QOU.Brings.GluedSphere

def icoGlued1 : List (List ℕ) :=
  [[0, 1, 7], [0, 6, 2], [0, 5, 6], [0, 7, 5], [1, 2, 8], [1, 3, 7], [1, 8, 3], [2, 6, 4], [2, 4, 8], [3, 11, 7], [3, 8, 9], [3, 9, 11], [4, 6, 10], [4, 9, 8], [4, 10, 9], [5, 10, 6], [5, 7, 11], [5, 11, 10], [9, 10, 11], [0, 107, 1], [0, 2, 106], [0, 106, 105], [0, 105, 107], [1, 108, 2], [1, 107, 103], [1, 103, 108], [2, 104, 106], [2, 108, 104], [103, 107, 111], [103, 109, 108], [103, 111, 109], [104, 110, 106], [104, 108, 109], [104, 109, 110], [105, 106, 110], [105, 111, 107], [105, 110, 111], [109, 111, 110]]

def icoGlued2 : List (List ℕ) :=
  [[0, 6, 2], [0, 5, 6], [0, 7, 5], [1, 2, 8], [1, 3, 7], [1, 8, 3], [2, 6, 4], [2, 4, 8], [3, 11, 7], [3, 8, 9], [3, 9, 11], [4, 6, 10], [4, 9, 8], [4, 10, 9], [5, 10, 6], [5, 7, 11], [5, 11, 10], [9, 10, 11], [0, 2, 106], [0, 106, 105], [0, 105, 7], [1, 108, 2], [1, 7, 103], [1, 103, 108], [2, 104, 106], [2, 108, 104], [103, 7, 111], [103, 109, 108], [103, 111, 109], [104, 110, 106], [104, 108, 109], [104, 109, 110], [105, 106, 110], [105, 111, 7], [105, 110, 111], [109, 111, 110]]

theorem ico_glued_m1 : medialOrbits icoGlued1 = 2 * 7 := by decide +kernel
theorem ico_glued_m2 : medialOrbits icoGlued2 = 2 * 6 := by decide +kernel

/-- Reduced Laplacian of the bipyramid graph on `0, 1, 2, 3, 103` (vertex `103` removed):
`0, 1, 2` have degree 4, `3` has degree 3. -/
def bipyrRed : Matrix (Fin 4) (Fin 4) ℤ :=
  !![4, -1, -1, -1; -1, 4, -1, -1; -1, -1, 4, -1; -1, -1, -1, 3]

theorem bipyramid_det : bipyrRed.det = 75 := by
  rw [bipyrRed, Matrix.det_succ_row_zero]
  simp [Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove,
    Fin.castSucc, Fin.succ, Fin.castAdd, Fin.castLE]

/-- **Interior edges of a disk patch.** From `3m = 2 E_int + b` and `b = m + 2 − 2i`. -/
theorem patch_interior_edges (m b i Eint : ℤ) (h3 : 3 * m = 2 * Eint + b)
    (hb : b = m + 2 - 2 * i) : Eint = m - 1 + i := by linarith

theorem one_facet_no_hinge : (1 : ℤ) - 1 + 0 = 0 := by norm_num
theorem two_facets_one_hinge : (2 : ℤ) - 1 + 0 = 1 := by norm_num

/-- The 1-cycle (one loop), reduced: empty matrix, determinant 1 (unknot, `w = 1`). -/
theorem unknot_det : (Matrix.of ![] : Matrix (Fin 0) (Fin 0) ℤ).det = 1 := by
  simp

/-- The 2-cycle (double edge), one vertex removed: determinant 2 (Hopf link, `w = 2`). -/
theorem hopf_det : (!![2] : Matrix (Fin 1) (Fin 1) ℤ).det = 2 := by
  simp

/-- A strip of `m` facets has `m − 1` interior edges, so 3 crossings need `m = 4`. -/
theorem strip_interior_edges : (4 : ℤ) - 1 + 0 = 3 := by norm_num

/-- The 3-cycle (trefoil Tait graph), one vertex removed. -/
theorem trefoil_det : (!![2, -1; -1, 2] : Matrix (Fin 2) (Fin 2) ℤ).det = 3 := by
  simp [Matrix.det_fin_two]

/-- Triangle with one doubled edge (figure-eight Tait graph), one vertex removed. -/
theorem figure_eight_det : (!![3, -1; -1, 2] : Matrix (Fin 2) (Fin 2) ℤ).det = 5 := by
  simp [Matrix.det_fin_two]

end QOU.Brings.KnotModels
