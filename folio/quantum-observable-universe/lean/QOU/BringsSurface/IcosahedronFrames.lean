import Mathlib.Tactic
import QOU.BringsSurface.BringLiftedTriangulation

/-!
# The five frames of the icosahedron, and the first narrowing step of the hourglass

Follow-ups to bean `qou-g2ph` (owner, 21:16Z). Pure combinatorics; the physical readings
(exceptional divisor, symmetry breaking) are speculative and stay out of this file.

1. **The 30 edges split into 5 frames** (`frame`). The 15 axes through opposite edge midpoints
   fall into 5 triples of mutually orthogonal axes (computed from coordinates in the probe
   `frames.py`). Combinatorially each frame is a **perfect matching** of the 12 vertices
   (`frames_perfect_matchings`), closed under the antipode (`frames_antipodal`), and the rotation
   generators `g1` (order 3) and `g2` (order 5) permute the frames (`frames_equivariant`). So
   `frame : edge → Fin 5` is a rotation-equivariant 1-factorisation (that the induced action on
   the 5 frames is all of `A₅` is standard and not checked here). A frame picks one of the 5 inscribed cubes; to pick
   one of the 10 inscribed tetrahedra needs one more bit, the chirality.
2. **The hourglass is not monotone on the icosahedron** (`ico_narrow_one`). Narrowing the contact
   face `(0, 2, 1)` once by a coned `1 → 3` split (new vertex `13` joined to `0, 2, 1` and the apex)
   and gluing two copies on the sub-face `(13, 0, 2)` gives centre-to-centre resistance
   `18377/67019 ≈ 0.27421`, **below** the unnarrowed `60/217 ≈ 0.27650` (unit conductances, no
   compensation). On the Bring lift the same steps give an increasing sequence (probe
   `narrow_bring.py`): `0.15955, 0.18174, 0.24179, 0.29304`.
-/

namespace QOU.Brings.Frames

open QOU.Brings.LiftedTriangulation

/-- The frame of each icosahedron edge `(i, j)`, `i < j`. -/
def frameTable : List ((ℕ × ℕ) × ℕ) :=
  [((0, 1), 0), ((0, 2), 1), ((0, 5), 2), ((0, 6), 3), ((0, 7), 4), ((1, 2), 2),
   ((1, 3), 1), ((1, 7), 3), ((1, 8), 4), ((2, 4), 0), ((2, 6), 4), ((2, 8), 3),
   ((3, 7), 2), ((3, 8), 0), ((3, 9), 3), ((3, 11), 4), ((4, 6), 2), ((4, 8), 1),
   ((4, 9), 4), ((4, 10), 3), ((5, 6), 0), ((5, 7), 1), ((5, 10), 4), ((5, 11), 3),
   ((6, 10), 1), ((7, 11), 0), ((8, 9), 2), ((9, 10), 0), ((9, 11), 1), ((10, 11), 2)]

def frame (e : ℕ × ℕ) : ℕ := ((frameTable.lookup (min e.1 e.2, max e.1 e.2)).getD 9)

/-- Icosahedron edges from the face table. -/
def icoEdges : List (ℕ × ℕ) :=
  ((icoFaces.flatMap fun t => (List.range 3).map (dedge t)).filter fun e => e.1 < e.2).eraseDups

def antipode : List ℕ := [9, 10, 11, 6, 7, 8, 3, 4, 5, 0, 1, 2]
def g1 : List ℕ := [2, 0, 1, 5, 3, 4, 8, 6, 7, 11, 9, 10]
def g2 : List ℕ := [0, 7, 1, 11, 8, 6, 2, 5, 3, 9, 4, 10]

def app (p : List ℕ) (v : ℕ) : ℕ := p.getD v 0
def appE (p : List ℕ) (e : ℕ × ℕ) : ℕ × ℕ := (app p e.1, app p e.2)

/-- The table covers exactly the 30 edges. -/
theorem frame_table_edges :
    icoEdges.length = 30 ∧ icoEdges.all (fun e => frameTable.any (·.1 == e)) = true ∧
      frameTable.length = 30 := by decide +kernel

/-- **Each frame is a perfect matching of the 12 vertices.** -/
theorem frames_perfect_matchings :
    (List.range 5).all (fun k =>
      (List.range 12).all fun v =>
        (frameTable.filter fun p => p.2 = k && (p.1.1 = v || p.1.2 = v)).length == 1) = true := by
  decide +kernel

/-- **The antipode and the rotations `g1`, `g2` are graph automorphisms, and each permutes the
frames: edges in one frame go to edges in one frame.** -/
def respects (p : List ℕ) : Bool :=
  icoEdges.all (fun e => icoEdges.contains (min (appE p e).1 (appE p e).2,
    max (appE p e).1 (appE p e).2)) &&
  icoEdges.all fun e => icoEdges.all fun f =>
    frame e != frame f || frame (appE p e) == frame (appE p f)

theorem frames_antipodal : respects antipode = true ∧
    icoEdges.all (fun e => frame (appE antipode e) == frame e) = true := by decide +kernel

theorem frames_equivariant : respects g1 = true ∧ respects g2 = true := by decide +kernel

/-- The induced permutations of the 5 frames. -/
def induced (p : List ℕ) : List ℕ :=
  (List.range 5).map fun k =>
    frame (appE p ((frameTable.find? fun q => q.2 = k).map (·.1) |>.getD (0, 0)))


/-! ## The first narrowing step -/

/-- Coned icosahedron (apex `12`) with face `(0, 2, 1)` split at `13`. -/
def narrowEdges : List (ℕ × ℕ) :=
  [(0, 1), (0, 2), (0, 5), (0, 6), (0, 7), (0, 12), (0, 13), (1, 2), (1, 3), (1, 7), (1, 8),
   (1, 12), (1, 13), (2, 4), (2, 6), (2, 8), (2, 12), (2, 13), (3, 7), (3, 8), (3, 9), (3, 11),
   (3, 12), (4, 6), (4, 8), (4, 9), (4, 10), (4, 12), (5, 6), (5, 7), (5, 10), (5, 11), (5, 12),
   (6, 10), (6, 12), (7, 11), (7, 12), (8, 9), (8, 12), (9, 10), (9, 11), (9, 12), (10, 11),
   (10, 12), (11, 12), (12, 13)]

/-- Potentials scaled by `D = 134038`, sub-face `(13, 0, 2)` grounded. -/
def narrowPhi : List ℤ :=
  [0, 7161, 0, 11750, 10231, 10231, 8481, 10000, 10000, 12481, 12047, 12481, 18377, 0]

def nflow (v : ℕ) : ℤ :=
  (narrowEdges.filter fun e => e.1 = v || e.2 = v).foldl
    (fun s e => s + (narrowPhi.getD v 0 - narrowPhi.getD (if e.1 = v then e.2 else e.1) 0)) 0

/-- **One narrowing step lowers the resistance on the icosahedron.** -/
theorem ico_narrow_one :
    nflow 12 = 134038 ∧
      [1, 3, 4, 5, 6, 7, 8, 9, 10, 11].all (fun v => nflow v == 0) = true ∧
      [13, 0, 2].all (fun v => narrowPhi.getD v 1 == 0) = true ∧
      (2 * 18377 : ℚ) / 134038 = 18377 / 67019 ∧ (18377 : ℚ) / 67019 < 60 / 217 := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, by norm_num, by norm_num⟩

end QOU.Brings.Frames
