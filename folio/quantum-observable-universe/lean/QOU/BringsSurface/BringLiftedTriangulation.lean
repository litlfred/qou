import Mathlib.Tactic.NormNum

/-!
# Bring's surface as an explicit 60-triangle, 24-vertex triangulation

An explicit vertex table for the `A₅`-equivariant 3-sheeted cover of the icosahedron, simply
branched over its 12 vertices. The abstract dart model of the same cover is
`QOU.BringsSurface.IcosahedralBranchedCoversG2.deg3_icosahedral_surface` (genus 4, `A₅`-free,
orbifold signature `(0; 2, 5, 5)`). This file gives it as a list of triangles, so that graph
computations (Kron reduction, Foster, spectra) can run on it directly. The isomorphism between
the two models is not proved here; `QOU.Brings.A5Action` proves directly that `A₅` acts on this
table with signature `(0; 2, 5, 5)`.

The table is produced by `computations/probes/icosahedral_volume/bring_lifted_tiling.py`: lifted
triangles are the 60 elements of `A₅`, and the edge gluing is the unique one (up to the base
triangle's `C₃`) giving 12 ramified and 12 unramified vertices. Vertex `v < 12` is the ramified
point over icosahedron vertex `v` (degree 10); vertex `12 + v` is the unramified one (degree 5).
The same probe checks that the generating vectors of signature `(2, 5, 5)` in `A₅` form one
class under `Aut(A₅) = S₅`, so a genus-4 surface with such an `A₅`-action is unique, hence is
Bring's curve. `QOU.Brings.CurveChambers.bring_curve_homeo`
proves without that argument that the realisation of the table is homeomorphic to Bring's curve.

## Results (all by `decide +kernel`)

* `triangles_valid`: 60 triangles, each with three distinct vertices below 24.
* `edges_count`, `edges_twice_opposite`: 90 edges, each in exactly two triangles, traversed in
  opposite directions (a closed oriented surface).
* `degrees`: vertices `0..11` have degree 10, vertices `12..23` have degree 5.
* `links_are_cycles`: the link of every vertex is one cycle (the surface is a manifold).
* `connected`: the 1-skeleton is connected.
* `euler_char`: `24 − 90 + 60 = −6`, so the genus is 4.
* `covers_icosahedron`: `v ↦ v % 12` sends each triangle onto an oriented face of the
  icosahedron, and each of the 20 faces has exactly 3 preimages.
* `riemann_hurwitz`: the ramification `Σ (deg v / 5 − 1) = 12`, and `2·4 − 2 = 3·(−2) + 12`.
-/

namespace QOU.Brings.LiftedTriangulation

/-- The 60 triangles, oriented. -/
def triangles : List (List ℕ) :=
  [[12, 2, 1], [14, 1, 0], [13, 0, 2], [12, 1, 7], [13, 7, 0], [19, 0, 1],
   [12, 6, 2], [18, 2, 0], [14, 0, 6], [12, 5, 6], [17, 6, 0], [18, 0, 5],
   [12, 7, 5], [19, 5, 0], [17, 0, 7], [13, 2, 8], [14, 8, 1], [20, 1, 2],
   [13, 3, 7], [15, 7, 1], [19, 1, 3], [13, 8, 3], [20, 3, 1], [15, 1, 8],
   [14, 6, 4], [18, 4, 2], [16, 2, 6], [14, 4, 8], [16, 8, 2], [20, 2, 4],
   [15, 11, 7], [23, 7, 3], [19, 3, 11], [15, 8, 9], [20, 9, 3], [21, 3, 8],
   [15, 9, 11], [21, 11, 3], [23, 3, 9], [16, 6, 10], [18, 10, 4], [22, 4, 6],
   [16, 9, 8], [21, 8, 4], [20, 4, 9], [16, 10, 9], [22, 9, 4], [21, 4, 10],
   [17, 10, 6], [22, 6, 5], [18, 5, 10], [17, 7, 11], [19, 11, 5], [23, 5, 7],
   [17, 11, 10], [23, 10, 5], [22, 5, 11], [21, 10, 11], [22, 11, 9], [23, 9, 10]]

/-- The 20 oriented faces of the icosahedron, on vertices `0..11`. -/
def icoFaces : List (List ℕ) :=
  [[0, 2, 1], [0, 1, 7], [0, 6, 2], [0, 5, 6], [0, 7, 5], [1, 2, 8],
   [1, 3, 7], [1, 8, 3], [2, 6, 4], [2, 4, 8], [3, 11, 7], [3, 8, 9],
   [3, 9, 11], [4, 6, 10], [4, 9, 8], [4, 10, 9], [5, 10, 6], [5, 7, 11],
   [5, 11, 10], [9, 10, 11]]

/-- The `k`-th directed edge of a triangle. -/
def dedge (t : List ℕ) (k : ℕ) : ℕ × ℕ := (t.getD k 0, t.getD ((k + 1) % 3) 0)

/-- All 180 directed edges. -/
def dedges : List (ℕ × ℕ) := triangles.flatMap fun t => (List.range 3).map (dedge t)

/-- The 90 undirected edges, each once as `(i, j)` with `i < j`. -/
def edges : List (ℕ × ℕ) := (dedges.filter fun e => e.1 < e.2).eraseDups

/-- `i` and `j` are adjacent. -/
def adj (i j : ℕ) : Bool := edges.contains (min i j, max i j)

/-- The neighbours of `v`. -/
def nbrs (v : ℕ) : List ℕ := (List.range 24).filter (adj v)

/-- The link of `v` as a successor map: in the triangle `(v, b, c)` (up to rotation), `b ↦ c`. -/
def linkNext (v b : ℕ) : ℕ :=
  (triangles.findSome? fun t =>
    (List.range 3).findSome? fun k =>
      if t.getD k 0 = v ∧ t.getD ((k + 1) % 3) 0 = b then some (t.getD ((k + 2) % 3) 0)
      else none).getD 0

theorem triangles_valid :
    triangles.length = 60 ∧ triangles.all (fun t => t.length = 3 ∧ t.Nodup ∧ t.all (· < 24)) := by
  decide +kernel

theorem edges_count : edges.length = 90 := by decide +kernel

/-- Every directed edge occurs once, and its reverse occurs once. -/
theorem edges_twice_opposite :
    dedges.Nodup ∧ dedges.all (fun e => dedges.contains (e.2, e.1)) := by decide +kernel

theorem degrees :
    (List.range 24).all fun v => (nbrs v).length = if v < 12 then 10 else 5 := by decide +kernel

/-- Starting from any neighbour, the link successor map returns after exactly `deg v` steps and
not before: the link is a single cycle. -/
theorem links_are_cycles :
    (List.range 24).all fun v =>
      let b := (nbrs v).getD 0 0
      let d := (nbrs v).length
      (linkNext v)^[d] b = b ∧ (List.range' 1 (d - 1)).all fun k => (linkNext v)^[k] b ≠ b := by
  decide +kernel

/-- Breadth-first closure from vertex 0. -/
def reach : ℕ → List ℕ
  | 0 => [0]
  | n + 1 => let r := reach n; (r ++ r.flatMap nbrs).eraseDups

theorem connected : (reach 6).length = 24 := by decide +kernel

theorem euler_char : (24 : ℤ) - edges.length + triangles.length = -6 := by
  rw [edges_count, triangles_valid.1]; norm_num

/-- A triangle, read as a cyclic word, equals an icosahedron face up to rotation. -/
def sameCyc (t f : List ℕ) : Bool := (List.range 3).any fun r => t.rotate r = f

theorem covers_icosahedron :
    icoFaces.length = 20 ∧
      triangles.all (fun t => icoFaces.any (sameCyc (t.map (· % 12)))) ∧
      icoFaces.all (fun f => (triangles.filter fun t => sameCyc (t.map (· % 12)) f).length = 3) := by
  decide +kernel

theorem riemann_hurwitz :
    ((List.range 24).map fun v => (nbrs v).length / 5 - 1).sum = 12 ∧
      (2 * 4 - 2 : ℤ) = 3 * (-2) + 12 := by
  decide +kernel

end QOU.Brings.LiftedTriangulation
