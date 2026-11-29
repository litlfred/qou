import QOU.BringsSurface.BringDiscreteSunset

/-!
# Colourings of the Bring map `{5,4}`

Formal backing for `rem:four-colourability` and `rem:four-colour-theorem`. The statements are
about the **map** (its vertices and its pentagonal faces), not about the surface. By Ringel–Youngs
(Proc. Nat. Acad. Sci. USA 60 (1968) 438–445), the chromatic number of the orientable surface of
genus `4` is the Heawood number `10`, whatever the metric or symmetry. That theorem is cited in
the remark, not proved here.

## Results (all by `decide +kernel`)

* **The 24 pentagons** (`pentagons_are_cycles`, `edges_twice`). The listed 24 vertex 5-tuples are
  closed 5-cycles of the vertex graph `Γ` of `BringDiscreteSunset.lean`, and every one of the
  60 edges of `Γ` lies in exactly two of them. The data are the 5-cycles of `Γ` (girth 5), produced by
  `computations/probes/bring_graph_spectra/bring_graph_invariants.py`; they are checked here, not
  assumed.
* **Faces are 2-colourable** (`faces_two_colourable`). Two pentagons that share an edge get
  different colours. Hence the face-adjacency (dual) graph is bipartite.
* **Vertices are 3-colourable and not 2-colourable** (`vertices_three_colourable`,
  `vertices_not_two_colourable`). An explicit proper 3-colouring exists, and the pentagon
  `0, 6, 12, 18, 24` is an odd cycle.
-/

namespace QOU.Brings.MapColourings

open QOU.Brings.DiscreteSunset

/-- The 24 pentagons of the Bring map, as closed vertex 5-cycles of `Γ`. -/
def pentagons : List (List ℕ) :=
  [[0, 6, 12, 18, 24], [0, 6, 27, 21, 15], [0, 15, 9, 28, 22], [0, 22, 16, 10, 24],
   [6, 12, 3, 26, 20], [6, 20, 14, 4, 27], [15, 9, 3, 23, 29], [15, 21, 2, 8, 29],
   [22, 11, 17, 1, 28], [22, 11, 25, 2, 16], [24, 10, 4, 19, 13], [24, 13, 7, 1, 18],
   [12, 18, 8, 2, 25], [12, 25, 19, 9, 3], [20, 26, 7, 13, 5], [20, 14, 8, 29, 5],
   [27, 17, 1, 7, 21], [27, 17, 23, 10, 4], [9, 28, 14, 4, 19], [21, 7, 26, 16, 2],
   [29, 23, 17, 11, 5], [11, 25, 19, 13, 5], [16, 10, 23, 3, 26], [28, 1, 18, 8, 14]]

/-- The colour of each pentagon. -/
def faceColour : List ℕ := [1, 0, 1, 0, 0, 1, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 1, 0, 0, 0, 1, 0, 1, 1]

/-- A proper 3-colouring of the vertices. -/
def vertexColour : List ℕ :=
  [0, 1, 0, 0, 1, 1, 1, 0, 1, 2, 0, 0, 2, 2, 2, 1, 2, 2, 0, 0, 0, 2, 1, 1, 1, 1, 1, 0, 0, 0]

/-- `i` and `j` are adjacent in `Γ`. -/
def adj (i j : ℕ) : Bool := (List.range 4).any fun k => nbr i k = j

/-- The `k`-th edge of a pentagon, as an unordered pair `(min, max)`. -/
def fedge (f : List ℕ) (k : ℕ) : ℕ × ℕ :=
  let a := f.getD k 0; let b := f.getD ((k + 1) % 5) 0; (min a b, max a b)

/-- The edges of `Γ`, each once, as `(i, j)` with `i < j`. -/
def edges : List (ℕ × ℕ) :=
  (idx.flatMap fun i => (List.range 4).map fun k => (i, nbr i k)).filter fun e => e.1 < e.2

/-- The pentagons that contain an edge `e`. -/
def facesOf (e : ℕ × ℕ) : List ℕ :=
  (List.range 24).filter fun p => (List.range 5).any fun k => fedge (pentagons.getD p []) k = e

/-- **The pentagons are 5-cycles of `Γ`.** Each has five distinct vertices below 30, and
consecutive vertices (cyclically) are adjacent. -/
theorem pentagons_are_cycles :
    pentagons.length = 24 ∧
      pentagons.all (fun f => f.length = 5 ∧ f.Nodup ∧ f.all (· < 30) ∧
        (List.range 5).all fun k => adj (f.getD k 0) (f.getD ((k + 1) % 5) 0)) := by
  decide +kernel

/-- **Every edge lies in exactly two pentagons**, and there are 60 edges. -/
theorem edges_twice : edges.length = 60 ∧ edges.all (fun e => (facesOf e).length = 2) := by
  decide +kernel

/-- **The faces of the Bring map are 2-colourable**: the two pentagons on each edge have
different colours. -/
theorem faces_two_colourable :
    edges.all fun e =>
      faceColour.getD ((facesOf e).getD 0 0) 0 ≠ faceColour.getD ((facesOf e).getD 1 0) 0 := by
  decide +kernel

/-- **The vertices of the Bring map are 3-colourable.** -/
theorem vertices_three_colourable :
    vertexColour.all (· < 3) ∧ vertexColour.length = 30 ∧
      edges.all fun e => vertexColour.getD e.1 0 ≠ vertexColour.getD e.2 0 := by
  decide +kernel

/-- **The vertices are not 2-colourable**: a pentagon is an odd cycle. No colouring `c` with
values in `Bool` is proper on all five edges of the pentagon `0, 6, 12, 18, 24`. -/
theorem vertices_not_two_colourable (c : ℕ → Bool) :
    ¬ (c 0 ≠ c 6 ∧ c 6 ≠ c 12 ∧ c 12 ≠ c 18 ∧ c 18 ≠ c 24 ∧ c 24 ≠ c 0) := by
  generalize c 0 = a, c 6 = b, c 12 = d, c 18 = e, c 24 = f
  revert a b d e f
  decide

end QOU.Brings.MapColourings
