import Mathlib.Tactic
import QOU.BringsSurface.BringLiftedTriangulation

/-!
# Architecture 1 on Bring's surface: onion shells, private centroids, a scalene table

Item (d) of bean `qou-g2ph`: grow a q-ball by accreting one prism shell over the 60-triangle
Bring lift (`QOU.Brings.LiftedTriangulation`, #10425) per tick, while splitting every existing
tetrahedron 1 → 4 at its centroid (`QOU.QTetrahedron.StellarTetrahedron`, #10438). The general
shell and gluing lemmas are in `QOU.QTetrahedron.ConedBall` (#10449). The coned Bring complex
is a pseudo-manifold (the link of the apex is Bring's surface, `χ = −6`); the resistor network
and the state sum only use its tetrahedra and their shared faces. The physical reading is
speculative and stays out of this file.

1. **Prism shells over Bring.** For every one of the 60 triangles, sorted `a < b < c`, the
   staircase `[a,b,c,c'], [a,b,b',c'], [a,a',b',c']` puts the diagonal `x — y'` on each wall
   `x < y` and never `x' — y` (`bring_prism_walls`). The diagonal depends only on the wall, so
   the 180 prism tetrahedra of a shell fit together with no new vertex.
2. **Cell count.** `N₀ = F₀`, `N_{k+1} = 4 N_k + 3 F₀` gives `N_k = F₀ (2·4ᵏ − 1)`
   (`cell_count`), so `60 (2·4ᵏ − 1)` on Bring.
3. **Private centroids decouple.** A centroid with four equal legs `w` to potentials `φᵢ` has
   energy `w Σ (c − φᵢ)²`, minimised at the mean with value `(w/4) Σ_{i<j} (φᵢ − φⱼ)²`
   (`centroid_energy`): the star–mesh value of #10438. If each cell has its own centroid, the
   total energy is a sum of terms each in one centroid, and minimising the sum is minimising each
   term (`private_minimisers`). So the boundary response of the whole tower, and the
   centre-to-centre transfer between two glued cells, is the one of level 0 with the edge
   weights raised by `w/4` per cell (no large matrix is inverted).
4. **A scalene table with 4 values on Bring, 5 on the icosahedron.** `ConedBall` and #10445
   showed 3 labels force `3 ∣ deg v`. With more values the obstruction goes away:
   `bring_scalene` gives conductances in `{1,2,3,4}` (read as `1, q, q², q³`) on the 90 edges
   so that every one of the 60 faces reads `min → mid → max` anticlockwise; `ico_scalene` does
   the same with `{1,…,5}` on the icosahedron. (A SAT search, not proved here, finds no table with
   4 values on the icosahedron.) Seen from the other side a face reads `max → mid → min`, so by
   `QOU.QTetrahedron.ChiralTransfer.scalene_not_self_mirror` a ball with such a table can share a
   face, with matching conductances, only with its mirror.
5. **The glued coned Bring pair.** Every one of the 60 triangles has vertex types `(10, 10, 5)`.
   Ground the face `(12, 2, 1)` of one coned Bring lift and inject unit current at the apex: the
   rational potentials `phi` satisfy Kirchhoff's law (`bring_grounded`, checked by multiplying,
   not inverting). Two copies glued type-matched have centre-to-centre resistance
   `5518385468 / 34586359859 ≈ 0.15955`.
-/

namespace QOU.Brings.OnionShell

open QOU.Brings.LiftedTriangulation

/-! ## 1. Prism shells -/

/-- The three tetrahedra of the prism over a sorted triangle; `true` marks the outer layer. -/
def prismTets (a b c : ℕ) : List (List (ℕ × Bool)) :=
  [[(a, false), (b, false), (c, false), (c, true)],
   [(a, false), (b, false), (b, true), (c, true)],
   [(a, false), (a, true), (b, true), (c, true)]]

def isEdge (a b c : ℕ) (u v : ℕ × Bool) : Bool :=
  (prismTets a b c).any fun t => t.contains u && t.contains v && u != v

/-- A triangle sorted increasingly. -/
def sorted3 (t : List ℕ) : ℕ × ℕ × ℕ :=
  let x := t.getD 0 0; let y := t.getD 1 0; let z := t.getD 2 0
  (min x (min y z), x + y + z - min x (min y z) - max x (max y z), max x (max y z))

/-- Every wall `x < y` of the prism over a triangle gets the diagonal `x — y'`. -/
def wallsOk (t : List ℕ) : Bool :=
  let (a, b, c) := sorted3 t
  a < b && b < c &&
  [(a, b), (a, c), (b, c)].all fun p =>
    isEdge a b c (p.1, false) (p.2, true) && !isEdge a b c (p.1, true) (p.2, false)

/-- **The prism shell over Bring's 60 triangles has consistent wall diagonals.** -/
theorem bring_prism_walls : triangles.all wallsOk = true := by decide +kernel

/-! ## 2. Cell count -/

def cells (F₀ : ℕ) : ℕ → ℕ
  | 0 => F₀
  | k + 1 => 4 * cells F₀ k + 3 * F₀

theorem cell_count (F₀ k : ℕ) : cells F₀ k + F₀ = 2 * F₀ * 4 ^ k := by
  induction k with
  | zero => simp [cells]; ring
  | succ k ih => simp only [cells]; rw [pow_succ]; nlinarith [ih]

theorem bring_cells (k : ℕ) : cells 60 k = 60 * (2 * 4 ^ k - 1) := by
  have h := cell_count 60 k
  have : 1 ≤ 4 ^ k := Nat.one_le_pow _ _ (by norm_num)
  omega

/-! ## 3. Private centroids -/

/-- **Star–mesh energy.** -/
theorem centroid_energy (w c p₀ p₁ p₂ p₃ : ℝ) (hw : 0 ≤ w) :
    let m := (p₀ + p₁ + p₂ + p₃) / 4
    let E := fun x => w * ((x - p₀) ^ 2 + (x - p₁) ^ 2 + (x - p₂) ^ 2 + (x - p₃) ^ 2)
    E m = w / 4 * ((p₀ - p₁) ^ 2 + (p₀ - p₂) ^ 2 + (p₀ - p₃) ^ 2 + (p₁ - p₂) ^ 2 +
      (p₁ - p₃) ^ 2 + (p₂ - p₃) ^ 2) ∧ E m ≤ E c := by
  intro m E
  constructor
  · simp only [E, m]; ring
  · have : E c = E m + 4 * w * (c - m) ^ 2 := by simp only [E, m]; ring
    rw [this]; nlinarith [sq_nonneg (c - m), mul_nonneg hw (sq_nonneg (c - m))]

/-- **Private variables decouple.** If `c⋆ t` minimises the cell term `f t`, then `c⋆` minimises
the sum over all cells, and the minimum is the sum of the cell minima. -/
theorem private_minimisers {ι : Type*} (s : Finset ι) (f : ι → ℝ → ℝ) (cstar : ι → ℝ)
    (hmin : ∀ t ∈ s, ∀ x, f t (cstar t) ≤ f t x) (c : ι → ℝ) :
    ∑ t ∈ s, f t (cstar t) ≤ ∑ t ∈ s, f t (c t) :=
  Finset.sum_le_sum fun t ht => hmin t ht (c t)

/-! ## 4. Scalene tables -/

/-- Faces read `min → mid → max` anticlockwise. -/
def ccwScalene (g : ℕ × ℕ → ℕ) (t : List ℕ) : Bool :=
  let e := fun i j => g (min i j, max i j)
  let x := e (t.getD 0 0) (t.getD 1 0); let y := e (t.getD 1 0) (t.getD 2 0)
  let z := e (t.getD 2 0) (t.getD 0 0)
  (x < y && y < z) || (y < z && z < x) || (z < x && x < y)

def table (l : List ((ℕ × ℕ) × ℕ)) (e : ℕ × ℕ) : ℕ := (l.lookup e).getD 0

/-- Edge conductances `1..4` on the Bring lift. -/
def bringTable : List ((ℕ × ℕ) × ℕ) :=
  [((0, 1), 2), ((0, 2), 2), ((0, 5), 4), ((0, 6), 4), ((0, 7), 3), ((0, 13), 1),
   ((0, 14), 3), ((0, 17), 2), ((0, 18), 3), ((0, 19), 1), ((1, 2), 2), ((1, 3), 4),
   ((1, 7), 4), ((1, 8), 2), ((1, 12), 3), ((1, 14), 4), ((1, 15), 1), ((1, 19), 3),
   ((1, 20), 1), ((2, 4), 4), ((2, 6), 2), ((2, 8), 4), ((2, 12), 4), ((2, 13), 3),
   ((2, 16), 1), ((2, 18), 1), ((2, 20), 3), ((3, 7), 4), ((3, 8), 2), ((3, 9), 2),
   ((3, 11), 2), ((3, 13), 3), ((3, 19), 1), ((3, 20), 3), ((3, 21), 4), ((3, 23), 1),
   ((4, 6), 2), ((4, 8), 4), ((4, 9), 3), ((4, 10), 2), ((4, 14), 3), ((4, 18), 3),
   ((4, 20), 2), ((4, 21), 1), ((4, 22), 1), ((5, 6), 4), ((5, 7), 2), ((5, 10), 4),
   ((5, 11), 2), ((5, 12), 3), ((5, 18), 2), ((5, 19), 3), ((5, 22), 1), ((5, 23), 1),
   ((6, 10), 2), ((6, 12), 1), ((6, 14), 1), ((6, 16), 4), ((6, 17), 3), ((6, 22), 3),
   ((7, 11), 2), ((7, 12), 1), ((7, 13), 2), ((7, 15), 3), ((7, 17), 4), ((7, 23), 3),
   ((8, 9), 2), ((8, 13), 1), ((8, 14), 1), ((8, 15), 4), ((8, 16), 3), ((8, 21), 3),
   ((9, 10), 4), ((9, 11), 4), ((9, 15), 3), ((9, 16), 1), ((9, 20), 1), ((9, 22), 2),
   ((9, 23), 3), ((10, 11), 4), ((10, 16), 3), ((10, 17), 1), ((10, 18), 1), ((10, 21), 3),
   ((10, 23), 2), ((11, 15), 1), ((11, 17), 3), ((11, 19), 4), ((11, 21), 1), ((11, 22), 3)]


/-- Edge conductances `1..5` on the icosahedron. -/
def icoTable : List ((ℕ × ℕ) × ℕ) :=
  
[((0, 1), 2), ((0, 2), 3), ((0, 5), 5), ((0, 6), 4), ((0, 7), 1), ((1, 2), 4),
   ((1, 3), 5), ((1, 7), 3), ((1, 8), 3), ((2, 4), 1), ((2, 6), 2), ((2, 8), 5),
   ((3, 7), 1), ((3, 8), 4), ((3, 9), 3), ((3, 11), 2), ((4, 6), 5), ((4, 8), 2),
   ((4, 9), 3), ((4, 10), 4), ((5, 6), 2), ((5, 7), 2), ((5, 10), 4), ((5, 11), 5),
   ((6, 10), 1), ((7, 11), 4), ((8, 9), 5), ((9, 10), 2), ((9, 11), 1), ((10, 11), 3)]

/-- **Every face of the Bring lift reads `min → mid → max` anticlockwise.** -/
theorem bring_scalene :
    triangles.all (ccwScalene (table bringTable)) = true ∧
      bringTable.all (fun p => 1 ≤ p.2 && p.2 ≤ 4) = true ∧ bringTable.length = 90 := by
  decide +kernel

/-- **Every face of the icosahedron reads `min → mid → max` anticlockwise.** -/
theorem ico_scalene :
    icoFaces.all (ccwScalene (table icoTable)) = true ∧
      icoTable.all (fun p => 1 ≤ p.2 && p.2 ≤ 5) = true ∧ icoTable.length = 30 := by
  decide +kernel


/-! ## 5. The glued coned Bring pair -/

/-- Potentials on the coned Bring lift (apex `24`), face `(12, 2, 1)` grounded, scaled by
`D = 138345439436` so that they are integers. -/
def phi : List ℤ :=
  [5222249496, 0, 0, 5945763556, 5945763556, 6024588750, 5463610650, 5463610650, 5384785456, 6581330076, 6746408356, 6746408356, 0, 5508863349, 5508863349, 5868817579, 5868817579, 6779843074, 5829296849, 5829296849, 4918271354, 6967650036, 6966412054, 6966412054, 11036770936]

/-- All 114 edges of the coned complex: 90 surface edges and 24 spokes. -/
def conedEdges : List (ℕ × ℕ) := edges ++ (List.range 24).map fun v => (v, 24)

/-- Net current leaving `v` (unit conductances). -/
def flow (v : ℕ) : ℤ :=
  (conedEdges.filter fun e => e.1 = v || e.2 = v).foldl
    (fun s e => s + (phi.getD v 0 - phi.getD (if e.1 = v then e.2 else e.1) 0)) 0

/-- **Grounding certificate.** With the face held at `0`, current `D` enters at the apex and
Kirchhoff's law holds at the other 21 vertices. By the reflection of the identity gluing (the face
is fixed, the two apexes swap), the glued pair has centre-to-centre resistance `2 φ(24) / D = 5518385468 / 34586359859`. -/
theorem bring_grounded :
    flow 24 = 138345439436 ∧ ((List.range 24).filter fun v => !([12, 2, 1].contains v)).all
      (fun v => flow v == 0) = true ∧
      [12, 2, 1].all (fun v => phi.getD v 1 == 0) = true ∧
      2 * phi.getD 24 0 * 34586359859 = 5518385468 * 138345439436 := by
  decide +kernel

end QOU.Brings.OnionShell
