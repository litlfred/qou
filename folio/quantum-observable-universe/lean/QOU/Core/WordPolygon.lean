import QOU.Core.PolygonMoves.Sound
import QOU.Core.TwoBridgeDiagram

/-!
# The polygon of a 2-bridge word

The 2-bridge link of a word with `n + 1` letters is drawn in space as a polygon with integer vertices. The crossing number `i` is drawn between the boundaries of
the cubes with the half widths `8 i` and `8 i + 8`, in four steps: the four strands are at the corners of the square, two of them go to the middle of the front
and of the back, they go on to the other corner, and all go on to the next cube. The strands start in two points near the centre, and they end in two points on
an axis.

* `Word.vertex`, `Word.edges`.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing.Word

open QOU.Core.PolygonMoves

variable {n : ℕ}

/-- The vertices in the crossing number `i` for the letter `true`: strand `j`, step `k`. -/
def crossVertex (i : ℕ) (j : Fin 4) (k : ℕ) : Pt :=
  let t : ℤ := 8 * i + 2 * k
  if k ≤ 1 then (![(t, t, 0), (-t, t, 0), (t, -t, 0), (-t, -t, 0)] : Fin 4 → Pt) j
  else if k = 2 then (![(t, t, 0), (-t, t, 0), (0, -(4 * i + 2), 4 * i + 2), (0, -(4 * i + 2), -(4 * i + 2))] : Fin 4 → Pt) j
  else (![(t, t, 0), (-t, t, 0), (-t, -t, 0), (t, -t, 0)] : Fin 4 → Pt) j

/-- The start and the end of the strands. -/
def endVertex (n i : ℕ) (j : Fin 4) (k : ℕ) : Pt :=
  if i = 0 ∧ k = 0 then ((![1, -1, 1, -1] : Fin 4 → ℤ) j, 0, 0)
  else if i = n ∧ k = 4 then ((16 * n + 12) * (![1, -1, -1, 1] : Fin 4 → ℤ) j, 0, 0) else crossVertex i j k

/-- The mirror image for the letter `false`. -/
def flipPt (b : Bool) (p : Pt) : Pt := if b then p else (p.2.1, p.1, p.2.2)

/-- **The vertices of the polygon.** -/
def vertex (w : Word n) (i : Fin (n + 1)) (j : Fin 4) (k : ℕ) : Pt := flipPt (w.letter i) (endVertex n i.val j k)

/-- **The edges of the polygon.** -/
def edges (w : Word n) : List Edge :=
  (List.finRange (n + 1)).flatMap fun i => (List.finRange 4).flatMap fun j => (List.range 4).map fun k => (w.vertex i j k, w.vertex i j (k + 1))

theorem mem_edges {w : Word n} {e : Edge} : e ∈ w.edges ↔ ∃ i j, ∃ k < 4, (w.vertex i j k, w.vertex i j (k + 1)) = e := by
  simp only [edges, List.mem_flatMap, List.mem_finRange, true_and, List.mem_map, List.mem_range]

end QOU.Core.OctahedralGluing.Word
