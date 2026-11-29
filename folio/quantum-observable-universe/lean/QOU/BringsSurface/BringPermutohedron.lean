import QOU.BringsSurface.BringMapColourings

/-!
# A permutohedron inside the Bring map `{5,4}`

The permutohedron of `S₄` (the truncated octahedron: 24 vertices, 36 edges, 6 squares,
8 hexagons) is the 3-cell of the braid-rewriting complex on 4 strands: its squares are the far
commutations `σ₁σ₃ = σ₃σ₁` and its hexagons the braid relations `σᵢσᵢ₊₁σᵢ = σᵢ₊₁σᵢσᵢ₊₁`.
Its 1-skeleton is the Cayley graph of `S₄` on the adjacent transpositions `s₀, s₁, s₂`.

This file places it on the 24 pentagons of the Bring map (`QOU.Brings.MapColourings.pentagons`).
The table `face` sends each permutation of `Fin 4` (listed lexicographically) to a pentagon.

## Results (all by `decide +kernel`)

* `face_bijective`: `face` is a bijection onto the 24 pentagons.
* `edges_are_dual_edges`: permutations differing by an adjacent transposition go to pentagons
  that share an edge of the map. So the permutohedron's 1-skeleton is a spanning subgraph of the
  dual graph `Γ*` (5-regular, 60 edges), using 36 of its edges.
* `squares_are_vertex_stars`: each of the 6 squares `{p, p s₀, p s₀ s₂, p s₂}` goes to the four
  pentagons around one vertex of the map. The six vertices are distinct.

Computed, not proved here (`computations/probes/icosahedral_volume/bring_permutohedron.py`): the
dual graph contains the permutohedron graph in 45 ways with squares on vertex stars. They form
three orbits of sizes 30, 10 and 5 under the 240 automorphisms of the map. The 5-orbit has
stabilizer of order 48 (`S₄ × C₂`), one copy for each point stabilizer `S₄ ⊂ S₅`. The table below
is from that orbit. Its 8 hexagons are 6-cycles of pentagons not around any vertex, and the
remaining 24 dual edges form six 4-cycles.
-/

namespace QOU.Brings.Permutohedron

open QOU.Brings.MapColourings

/-- The 24 permutations of `{0,1,2,3}`, in lexicographic order. -/
def perms : List (List ℕ) := [[0, 1, 2, 3], [0, 1, 3, 2], [0, 2, 1, 3], [0, 2, 3, 1], [0, 3, 1, 2],
  [0, 3, 2, 1], [1, 0, 2, 3], [1, 0, 3, 2], [1, 2, 0, 3], [1, 2, 3, 0], [1, 3, 0, 2], [1, 3, 2, 0],
  [2, 0, 1, 3], [2, 0, 3, 1], [2, 1, 0, 3], [2, 1, 3, 0], [2, 3, 0, 1], [2, 3, 1, 0], [3, 0, 1, 2],
  [3, 0, 2, 1], [3, 1, 0, 2], [3, 1, 2, 0], [3, 2, 0, 1], [3, 2, 1, 0]]

/-- The pentagon assigned to the `i`-th permutation. -/
def faceTable : List ℕ :=
  [0, 4, 11, 16, 22, 17, 1, 5, 7, 12, 18, 13, 14, 19, 15, 23, 9, 8, 3, 10, 2, 6, 21, 20]

/-- Swap positions `i` and `i+1` (right multiplication by `sᵢ`). -/
def sw (p : List ℕ) (i : ℕ) : List ℕ :=
  (List.range 4).map fun k =>
    if k = i then p.getD (i + 1) 0 else if k = i + 1 then p.getD i 0 else p.getD k 0

/-- The pentagon of a permutation. -/
def face (p : List ℕ) : ℕ := faceTable.getD (perms.idxOf p) 0

/-- Two pentagons share an edge of the map. -/
def shareEdge (a b : ℕ) : Bool :=
  (List.range 5).any fun k => (List.range 5).any fun l =>
    fedge (pentagons.getD a []) k = fedge (pentagons.getD b []) l

/-- The vertices of the map lying on all four given pentagons. -/
def commonVertex (fs : List ℕ) : List ℕ :=
  (List.range 30).filter fun v => fs.all fun f => (pentagons.getD f []).contains v

theorem face_bijective :
    faceTable.length = 24 ∧ faceTable.Nodup ∧ faceTable.all (· < 24) ∧ perms.Nodup := by
  decide +kernel

theorem edges_are_dual_edges :
    perms.all fun p => (List.range 3).all fun i => shareEdge (face p) (face (sw p i)) := by
  decide +kernel

/-- The six squares and the vertex at the centre of each. -/
def squareCentres : List (List ℕ) :=
  (perms.filter fun p => p.getD 0 0 < p.getD 1 0 ∧ p.getD 2 0 < p.getD 3 0).map fun p =>
    commonVertex [face p, face (sw p 0), face (sw (sw p 0) 2), face (sw p 2)]

theorem squares_are_vertex_stars :
    squareCentres.length = 6 ∧ squareCentres.all (·.length = 1) ∧
      (squareCentres.map (·.getD 0 0)).Nodup := by
  decide +kernel

end QOU.Brings.Permutohedron
