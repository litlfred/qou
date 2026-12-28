import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Tactic.Abel

/-!
# The nerve of a genus-4 triangulation: the tables (route R3, step S1b)

A fixed closed oriented triangulated surface of genus 4: four 7-vertex tori glued
by connected sum along faces. 19 vertices, 75 edges, 50 faces, so
`χ = 19 − 75 + 50 = −6`. The data were generated and checked (simplicial, every
edge in exactly two faces, every vertex link a single cycle, consistently
oriented) by `computations/probes/genus4_connected_sum_triangulation.py`; the
facts used below are re-checked here by the kernel.

## Results, all sorry-free

* `cert`: an integer certificate, checked by `decide +kernel`: for each face
  `g`, a signed path of edges in the dual graph to face `0` whose coboundary is
  `[g] − [0]`.
* `colD`, `edge_ne`, `side_sq`: each edge lies in two faces with opposite
  orientations, has two ends, and each side of a face is one listed edge.
* `face_distinct`, `face0_unique`: a face has three vertices, and no other face
  has those of face `0`.

These facts make the tables a `CentralExtension.Cech.TriSurface`
(`QOU.Core.Cech.Genus4TriSurface`). That `H²` of the nerve is `A`, by the oriented
face sum `φ ↦ Σ_f φ f`, and the degree of a cochain are proved there for every
such surface (`QOU.Core.Cech.TriSurface`).

-- Ref: [leitner2026] lifting-and-descent, route R3, surface step S1
-/

namespace CentralExtension.Cech.Genus4

def fA : Fin 50 → Fin 19 := ![1, 2, 3, 4, 5, 6, 3, 4, 5, 6, 0, 1, 2, 1, 7, 0, 8, 9, 10, 0, 8, 9, 10, 3, 1, 1, 11, 7, 12, 13, 14, 7, 12, 13, 14, 10, 1, 1, 15, 11, 16, 17, 18, 11, 16, 17, 18, 14, 1, 15]

def fB : Fin 50 → Fin 19 := ![2, 3, 4, 5, 6, 0, 2, 3, 4, 5, 6, 0, 1, 7, 0, 8, 9, 10, 3, 7, 0, 8, 9, 10, 3, 11, 7, 12, 13, 14, 10, 11, 7, 12, 13, 14, 10, 15, 11, 16, 17, 18, 14, 15, 11, 16, 17, 18, 14, 1]

def fC : Fin 50 → Fin 19 := ![4, 5, 6, 0, 1, 2, 0, 1, 2, 3, 4, 5, 6, 8, 9, 10, 3, 1, 7, 3, 1, 7, 0, 8, 9, 12, 13, 14, 10, 1, 11, 10, 1, 11, 7, 12, 13, 16, 17, 18, 14, 1, 15, 14, 1, 15, 11, 16, 17, 18]

def eA : Fin 75 → Fin 19 := ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 4, 4, 5, 7, 7, 7, 7, 7, 7, 7, 8, 8, 9, 10, 10, 10, 10, 11, 11, 11, 11, 11, 11, 11, 12, 12, 13, 14, 14, 14, 14, 15, 15, 15, 16, 16, 17]

def eB : Fin 75 → Fin 19 := ![1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 3, 4, 5, 6, 4, 5, 6, 7, 8, 9, 10, 5, 6, 6, 8, 9, 10, 11, 12, 13, 14, 9, 10, 10, 11, 12, 13, 14, 12, 13, 14, 15, 16, 17, 18, 13, 14, 14, 15, 16, 17, 18, 16, 17, 18, 17, 18, 18]

def paths : Fin 50 → List (Fin 75 × ℤ) := ![[],
  [((29 : Fin 75), (-1 : ℤ)), ((28 : Fin 75), (-1 : ℤ))],
  [((31 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((38 : Fin 75), (1 : ℤ)), ((28 : Fin 75), (-1 : ℤ))],
  [((14 : Fin 75), (-1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((30 : Fin 75), (1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((1 : Fin 75), (-1 : ℤ)), ((30 : Fin 75), (1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((12 : Fin 75), (1 : ℤ))],
  [((28 : Fin 75), (-1 : ℤ))],
  [((40 : Fin 75), (-1 : ℤ)), ((14 : Fin 75), (-1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((5 : Fin 75), (1 : ℤ)), ((30 : Fin 75), (1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((13 : Fin 75), (-1 : ℤ)), ((14 : Fin 75), (-1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((10 : Fin 75), (-1 : ℤ))],
  [((16 : Fin 75), (-1 : ℤ)), ((0 : Fin 75), (1 : ℤ)), ((13 : Fin 75), (-1 : ℤ)), ((14 : Fin 75), (-1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((6 : Fin 75), (-1 : ℤ)), ((2 : Fin 75), (-1 : ℤ)), ((1 : Fin 75), (-1 : ℤ)), ((30 : Fin 75), (1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((7 : Fin 75), (1 : ℤ)), ((0 : Fin 75), (1 : ℤ)), ((13 : Fin 75), (-1 : ℤ)), ((14 : Fin 75), (-1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((36 : Fin 75), (-1 : ℤ)), ((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((17 : Fin 75), (1 : ℤ)), ((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((34 : Fin 75), (1 : ℤ)), ((2 : Fin 75), (-1 : ℤ)), ((1 : Fin 75), (-1 : ℤ)), ((30 : Fin 75), (1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((2 : Fin 75), (-1 : ℤ)), ((1 : Fin 75), (-1 : ℤ)), ((30 : Fin 75), (1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((0 : Fin 75), (1 : ℤ)), ((13 : Fin 75), (-1 : ℤ)), ((14 : Fin 75), (-1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((48 : Fin 75), (-1 : ℤ)), ((36 : Fin 75), (-1 : ℤ)), ((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((50 : Fin 75), (-1 : ℤ)), ((17 : Fin 75), (1 : ℤ)), ((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((35 : Fin 75), (-1 : ℤ)), ((36 : Fin 75), (-1 : ℤ)), ((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((20 : Fin 75), (-1 : ℤ)), ((15 : Fin 75), (-1 : ℤ)), ((16 : Fin 75), (-1 : ℤ)), ((0 : Fin 75), (1 : ℤ)), ((13 : Fin 75), (-1 : ℤ)), ((14 : Fin 75), (-1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((44 : Fin 75), (-1 : ℤ)), ((43 : Fin 75), (-1 : ℤ)), ((34 : Fin 75), (1 : ℤ)), ((2 : Fin 75), (-1 : ℤ)), ((1 : Fin 75), (-1 : ℤ)), ((30 : Fin 75), (1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((45 : Fin 75), (1 : ℤ)), ((15 : Fin 75), (-1 : ℤ)), ((16 : Fin 75), (-1 : ℤ)), ((0 : Fin 75), (1 : ℤ)), ((13 : Fin 75), (-1 : ℤ)), ((14 : Fin 75), (-1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((53 : Fin 75), (-1 : ℤ)), ((18 : Fin 75), (1 : ℤ)), ((17 : Fin 75), (1 : ℤ)), ((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((21 : Fin 75), (1 : ℤ)), ((18 : Fin 75), (1 : ℤ)), ((17 : Fin 75), (1 : ℤ)), ((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((51 : Fin 75), (1 : ℤ)), ((43 : Fin 75), (-1 : ℤ)), ((34 : Fin 75), (1 : ℤ)), ((2 : Fin 75), (-1 : ℤ)), ((1 : Fin 75), (-1 : ℤ)), ((30 : Fin 75), (1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((43 : Fin 75), (-1 : ℤ)), ((34 : Fin 75), (1 : ℤ)), ((2 : Fin 75), (-1 : ℤ)), ((1 : Fin 75), (-1 : ℤ)), ((30 : Fin 75), (1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((15 : Fin 75), (-1 : ℤ)), ((16 : Fin 75), (-1 : ℤ)), ((0 : Fin 75), (1 : ℤ)), ((13 : Fin 75), (-1 : ℤ)), ((14 : Fin 75), (-1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((62 : Fin 75), (-1 : ℤ)), ((53 : Fin 75), (-1 : ℤ)), ((18 : Fin 75), (1 : ℤ)), ((17 : Fin 75), (1 : ℤ)), ((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((64 : Fin 75), (-1 : ℤ)), ((21 : Fin 75), (1 : ℤ)), ((18 : Fin 75), (1 : ℤ)), ((17 : Fin 75), (1 : ℤ)), ((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((52 : Fin 75), (-1 : ℤ)), ((53 : Fin 75), (-1 : ℤ)), ((18 : Fin 75), (1 : ℤ)), ((17 : Fin 75), (1 : ℤ)), ((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((18 : Fin 75), (1 : ℤ)), ((17 : Fin 75), (1 : ℤ)), ((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((24 : Fin 75), (-1 : ℤ)), ((19 : Fin 75), (-1 : ℤ)), ((20 : Fin 75), (-1 : ℤ)), ((15 : Fin 75), (-1 : ℤ)), ((16 : Fin 75), (-1 : ℤ)), ((0 : Fin 75), (1 : ℤ)), ((13 : Fin 75), (-1 : ℤ)), ((14 : Fin 75), (-1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((58 : Fin 75), (-1 : ℤ)), ((57 : Fin 75), (-1 : ℤ)), ((51 : Fin 75), (1 : ℤ)), ((43 : Fin 75), (-1 : ℤ)), ((34 : Fin 75), (1 : ℤ)), ((2 : Fin 75), (-1 : ℤ)), ((1 : Fin 75), (-1 : ℤ)), ((30 : Fin 75), (1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((59 : Fin 75), (1 : ℤ)), ((19 : Fin 75), (-1 : ℤ)), ((20 : Fin 75), (-1 : ℤ)), ((15 : Fin 75), (-1 : ℤ)), ((16 : Fin 75), (-1 : ℤ)), ((0 : Fin 75), (1 : ℤ)), ((13 : Fin 75), (-1 : ℤ)), ((14 : Fin 75), (-1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((67 : Fin 75), (-1 : ℤ)), ((22 : Fin 75), (1 : ℤ)), ((21 : Fin 75), (1 : ℤ)), ((18 : Fin 75), (1 : ℤ)), ((17 : Fin 75), (1 : ℤ)), ((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((25 : Fin 75), (1 : ℤ)), ((22 : Fin 75), (1 : ℤ)), ((21 : Fin 75), (1 : ℤ)), ((18 : Fin 75), (1 : ℤ)), ((17 : Fin 75), (1 : ℤ)), ((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((65 : Fin 75), (1 : ℤ)), ((57 : Fin 75), (-1 : ℤ)), ((51 : Fin 75), (1 : ℤ)), ((43 : Fin 75), (-1 : ℤ)), ((34 : Fin 75), (1 : ℤ)), ((2 : Fin 75), (-1 : ℤ)), ((1 : Fin 75), (-1 : ℤ)), ((30 : Fin 75), (1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((57 : Fin 75), (-1 : ℤ)), ((51 : Fin 75), (1 : ℤ)), ((43 : Fin 75), (-1 : ℤ)), ((34 : Fin 75), (1 : ℤ)), ((2 : Fin 75), (-1 : ℤ)), ((1 : Fin 75), (-1 : ℤ)), ((30 : Fin 75), (1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((19 : Fin 75), (-1 : ℤ)), ((20 : Fin 75), (-1 : ℤ)), ((15 : Fin 75), (-1 : ℤ)), ((16 : Fin 75), (-1 : ℤ)), ((0 : Fin 75), (1 : ℤ)), ((13 : Fin 75), (-1 : ℤ)), ((14 : Fin 75), (-1 : ℤ)), ((10 : Fin 75), (-1 : ℤ))],
  [((72 : Fin 75), (-1 : ℤ)), ((67 : Fin 75), (-1 : ℤ)), ((22 : Fin 75), (1 : ℤ)), ((21 : Fin 75), (1 : ℤ)), ((18 : Fin 75), (1 : ℤ)), ((17 : Fin 75), (1 : ℤ)), ((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((74 : Fin 75), (-1 : ℤ)), ((25 : Fin 75), (1 : ℤ)), ((22 : Fin 75), (1 : ℤ)), ((21 : Fin 75), (1 : ℤ)), ((18 : Fin 75), (1 : ℤ)), ((17 : Fin 75), (1 : ℤ)), ((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((66 : Fin 75), (-1 : ℤ)), ((67 : Fin 75), (-1 : ℤ)), ((22 : Fin 75), (1 : ℤ)), ((21 : Fin 75), (1 : ℤ)), ((18 : Fin 75), (1 : ℤ)), ((17 : Fin 75), (1 : ℤ)), ((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((22 : Fin 75), (1 : ℤ)), ((21 : Fin 75), (1 : ℤ)), ((18 : Fin 75), (1 : ℤ)), ((17 : Fin 75), (1 : ℤ)), ((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))],
  [((26 : Fin 75), (1 : ℤ)), ((25 : Fin 75), (1 : ℤ)), ((22 : Fin 75), (1 : ℤ)), ((21 : Fin 75), (1 : ℤ)), ((18 : Fin 75), (1 : ℤ)), ((17 : Fin 75), (1 : ℤ)), ((11 : Fin 75), (1 : ℤ)), ((12 : Fin 75), (1 : ℤ))]]

/-- Incidence of the ordered pair `(x, y)` with edge `e`: `+1` if it is the edge
as listed, `−1` if reversed, `0` otherwise. -/
def inc (x y : Fin 19) (e : Fin 75) : ℤ :=
  if x = eA e ∧ y = eB e then 1 else if y = eA e ∧ x = eB e then -1 else 0

/-- Coboundary matrix: incidence of face `f` with edge `e`. -/
def D (f : Fin 50) (e : Fin 75) : ℤ :=
  inc (fA f) (fB f) e + inc (fB f) (fC f) e - inc (fA f) (fC f) e

def colSum (f g : Fin 50) : ℤ := ((paths g).map (fun p => p.2 * D f p.1)).sum

/-- **The certificate.** Coboundary of path `g` is `[g] − [0]`. -/
theorem cert : ∀ f g : Fin 50,
    colSum f g = (if f = g then 1 else 0) - (if f = 0 then 1 else 0) := by
  decide +kernel

/-- Every edge lies in two faces with opposite orientations. -/
theorem colD : ∀ e : Fin 75, ∑ f, D f e = 0 := by decide +kernel

theorem edge_ne : ∀ e : Fin 75, eA e ≠ eB e := by decide +kernel

/-- Each side of each face is exactly one listed edge. -/
theorem side_sq : ∀ f : Fin 50, (∑ e, inc (fA f) (fB f) e ^ 2) = 1 ∧
    (∑ e, inc (fB f) (fC f) e ^ 2) = 1 ∧ (∑ e, inc (fA f) (fC f) e ^ 2) = 1 := by
  decide +kernel

/-- The three vertices of face `f`. -/
def face4 (f : Fin 50) : Finset (Fin 19) := {fA f, fB f, fC f}

theorem face_distinct : ∀ f : Fin 50, fA f ≠ fB f ∧ fB f ≠ fC f ∧ fA f ≠ fC f := by
  decide +kernel

theorem face0_unique : ∀ h : Fin 50, h ≠ 0 →
    ¬ (fA 0 ∈ face4 h ∧ fB 0 ∈ face4 h ∧ fC 0 ∈ face4 h) := by
  decide +kernel

end CentralExtension.Cech.Genus4
