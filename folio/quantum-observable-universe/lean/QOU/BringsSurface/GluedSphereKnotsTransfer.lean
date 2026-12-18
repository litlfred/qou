import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Notation
import QOU.BraidsAndKnots.PhotonSixJ

/-!
# Glued q-spheres: the twisted transfer, a Hecke chain character, medial knots, refinement limits

Items T, E, K, C of bean `qou-g2ph`. Pure mathematics; physical readings stay out of this file.

**T. The full twisted transfer is positive in the quantum-dimension metric.** With the involution
`F` of `PhotonSixJ` and `Θ = diag(θ₀, θ₂, θ₄)`, the transfer `T = F Θ F` satisfies `F T F = Θ`
(`transfer_conj`), so its eigenvalues are the twists. `F D = D Fᵀ` for
`D = diag(1, Δ₂, Δ₄)` (`F_selfadjoint`), hence `T D = F (Θ D) Fᵀ` (`transfer_D`): a congruence of a
positive diagonal, so `T` is positive definite for the `D`-inner product whenever the `θ`'s and
`Δ`'s are positive (`transfer_form`). Its entries have mixed signs (computed), so positivity is
metric, not entrywise.

**E. A chain word with a negative two-row character.** On the weight-one subspace of
`(K²)^{⊗4}` the Hecke generators (QOU §7a, `(σ − q)(σ + q⁻¹) = 0`) act by the `4 × 4` matrices
`s1, s2, s3`, which satisfy the Hecke and braid relations (`hecke_quadratic`, `hecke_braid`). The
trace of `σ₁σ₂σ₃` there is `q³ − q` (`chain_trace`), and on the weight-zero line it is `q³`. By
quantum Schur–Weyl duality (cited, not proved here) the weight-one space is `[4] ⊕ [3,1]` and the
weight-zero line is `[4]`, so `χ_{[3,1]}(σ₁σ₂σ₃) = −q < 0` for every `q > 0`, while the QTet face
`(2,2,2)` is admissible with `Δ₂ > 0`. So face admissibility does not give character positivity.

**K. Medial knots of glued spheres.** The medial link of a triangulated sphere has a strand
through every edge midpoint, crossing there. Gluing two spheres along a patch (removing the patch
from both, mirror on one side) gives a new sphere triangulation. `medialOrbits` counts the
directed strand orbits (twice the number of components). Two tetrahedra (Borromean rings, 3
components, `tet_components`) glued on one face give the triangular bipyramid, whose medial link
is a **knot** (`bipyramid_knot`: one component, 9 crossings). By Menasco, the medial link of a
3-connected plane graph is prime and non-split (cited); every sphere triangulation is
3-connected. So a single shared facet already yields a prime alternating knot, not a connected
sum: a connected sum comes from gluing at a vertex (1-sum of the Tait graphs).

**C. What a Kron-exact refinement step allows.** If the new vertices are pairwise non-adjacent
(the condition for star–mesh elimination to stay on the old graph), a clique holds at most one
new vertex (`clique_one_new`), so each fine tetrahedron has at least three old vertices and an old
triangle as a face. A triangle is a face of at most two tetrahedra, so the number of fine
tetrahedra is at most twice the number of old triangles (`fine_cells_le`): Kron-exact steps
multiply the cell count by about 4 at most, which the 1 → 4 centroid split attains. (A full
no-go, "no refinement is both Kron-exact and shape-regular", is not proved here: splitting an edge
whose ring of neighbours is not a clique leaks by positive Schur fill-in, as the certificates in
`ChiralPatch.midpoint_leak` and `ConedBall.red_refinement_leak` show, but refinements that remove
degree-3 edges are not ruled out.)

**Two models of a knot state (K).** Here every edge is a crossing (the alternating medial
diagram). In a model where crossings live only on edges strictly inside the shared patch, one
facet has no interior edge, so two unknots stay unknotted; the two models answer different
questions.

**Selection rule on Bring.** Gluing two coned Bring lifts with vertex types mismatched gives
resistance `68327565206 / 416338375877 ≈ 0.16412` (`bring_mismatch`, integer certificate), larger
than the type-matched `5518385468 / 34586359859 ≈ 0.15955` (`matched_lt_mismatched`). Refining one
branch only, `k` times, leaves `1 + 3k` cells (`lazy_cells`).
-/

namespace QOU.Brings.GluedSphere

/-! ## T. The twisted transfer -/

open QOU.QTetrahedron.PhotonSixJ Matrix

section T
variable {K : Type*} [CommRing K]

def Dg (d : K) : Matrix (Fin 3) (Fin 3) K := diagonal ![1, d ^ 2 - 1, d ^ 4 - 3 * d ^ 2 + 1]

theorem F_selfadjoint (d : K) (h1 : IsUnit (d ^ 2 - 1)) (h2 : IsUnit (d ^ 2 - 2)) :
    F d * Dg d = Dg d * (F d).transpose := by
  have e1 := Ring.mul_inverse_cancel _ h1
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [F, Dg, Matrix.mul_apply, Fin.sum_univ_three, Matrix.diagonal]
  · linear_combination e1
  · ring
  · linear_combination -e1
  · ring
  · linear_combination (Ring.inverse (d ^ 2 - 2)*(d^2 - d - 1)*(d^2 + d - 1)) * e1
  · linear_combination (-Ring.inverse (d ^ 2 - 2)*(d^2 - d - 1)*(d^2 + d - 1)) * e1
  · ring

theorem transfer_conj (d : K) (h1 : IsUnit (d ^ 2 - 1)) (h2 : IsUnit (d ^ 2 - 2))
    (Θ : Matrix (Fin 3) (Fin 3) K) : F d * (F d * Θ * F d) * F d = Θ := by
  have h := F_sq d h1 h2
  calc F d * (F d * Θ * F d) * F d = (F d * F d) * Θ * (F d * F d) := by
        simp only [Matrix.mul_assoc]
    _ = Θ := by rw [h, Matrix.one_mul, Matrix.mul_one]

theorem transfer_D (d : K) (h1 : IsUnit (d ^ 2 - 1)) (h2 : IsUnit (d ^ 2 - 2)) (θ : Fin 3 → K) :
    F d * diagonal θ * F d * Dg d = F d * (diagonal θ * Dg d) * (F d).transpose := by
  rw [Matrix.mul_assoc (F d * diagonal θ), F_selfadjoint d h1 h2]
  simp only [Matrix.mul_assoc]

end T

/-- **The `D`-quadratic form of the transfer is a positive sum of squares.** -/
theorem transfer_form (d : ℝ) (h1 : d ^ 2 - 1 ≠ 0) (h2 : d ^ 2 - 2 ≠ 0) (θ : Fin 3 → ℝ)
    (x : Fin 3 → ℝ) :
    x ⬝ᵥ ((F d * diagonal θ * F d * Dg d) *ᵥ x) =
      ∑ i, θ i * ![1, d ^ 2 - 1, d ^ 4 - 3 * d ^ 2 + 1] i * ((F d).transpose *ᵥ x) i ^ 2 := by
  rw [transfer_D d (isUnit_iff_ne_zero.mpr h1) (isUnit_iff_ne_zero.mpr h2), Dg,
    diagonal_mul_diagonal, ← Matrix.mulVec_mulVec,
    ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose]
  simp only [dotProduct, Matrix.mulVec_diagonal]
  exact Finset.sum_congr rfl fun i _ => by ring

/-! ## E. A Hecke chain character -/

section E
variable {K : Type*} [CommRing K]

/-- Hecke generators on the weight-one space, basis `0001, 0010, 0100, 1000`. -/
noncomputable def s1 (q : K) : Matrix (Fin 4) (Fin 4) K :=
  !![q, 0, 0, 0; 0, q, 0, 0; 0, 0, q - Ring.inverse q, 1; 0, 0, 1, 0]
noncomputable def s2 (q : K) : Matrix (Fin 4) (Fin 4) K :=
  !![q, 0, 0, 0; 0, q - Ring.inverse q, 1, 0; 0, 1, 0, 0; 0, 0, 0, q]
noncomputable def s3 (q : K) : Matrix (Fin 4) (Fin 4) K :=
  !![q - Ring.inverse q, 1, 0, 0; 1, 0, 0, 0; 0, 0, q, 0; 0, 0, 0, q]

set_option maxHeartbeats 4000000 in
theorem hecke_quadratic (q : K) (hq : IsUnit q) :
    (s1 q - q • 1) * (s1 q + Ring.inverse q • 1) = 0 ∧ (s2 q - q • 1) * (s2 q + Ring.inverse q • 1) = 0 ∧
      (s3 q - q • 1) * (s3 q + Ring.inverse q • 1) = 0 := by
  have hi : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  refine ⟨?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [s1, s2, s3, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply] <;>
    first
      | ring1
      | linear_combination (-1 : K) * hi
      | linear_combination hi
      | linear_combination (Ring.inverse q - 1) * hi
      | linear_combination (1 - Ring.inverse q) * hi
      | linear_combination Ring.inverse q * hi
      | linear_combination (-Ring.inverse q) * hi
      | linear_combination (q - Ring.inverse q) * hi
      | linear_combination (Ring.inverse q - q) * hi
      | linear_combination (2 * q - Ring.inverse q) * hi
      | linear_combination (Ring.inverse q - 2 * q) * hi

set_option maxHeartbeats 4000000 in
theorem hecke_braid (q : K) (hq : IsUnit q) :
    s1 q * s2 q * s1 q = s2 q * s1 q * s2 q ∧ s2 q * s3 q * s2 q = s3 q * s2 q * s3 q ∧
      s1 q * s3 q = s3 q * s1 q := by
  have hi : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  refine ⟨?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [s1, s2, s3, Matrix.mul_apply, Fin.sum_univ_four] <;>
    first
      | ring1
      | linear_combination (-1 : K) * hi
      | linear_combination hi
      | linear_combination (Ring.inverse q - 1) * hi
      | linear_combination (1 - Ring.inverse q) * hi
      | linear_combination Ring.inverse q * hi
      | linear_combination (-Ring.inverse q) * hi
      | linear_combination (q - Ring.inverse q) * hi
      | linear_combination (Ring.inverse q - q) * hi
      | linear_combination (2 * q - Ring.inverse q) * hi
      | linear_combination (Ring.inverse q - 2 * q) * hi

/-- **The chain word `σ₁σ₂σ₃` has trace `q³ − q` on the weight-one space.** -/
theorem chain_trace (q : K) (hq : IsUnit q) : (s1 q * s2 q * s3 q).trace = q ^ 3 - q := by
  have hi : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  simp [Matrix.trace, s1, s2, s3, Fin.sum_univ_four]
  linear_combination -q * hi

end E

/-! ## K. Medial knots -/

/-- A strand state: on the arc at corner `x` of face `f`, heading to the edge `{x, u}`. -/
abbrev St := List ℕ × ℕ × ℕ

/-- Cross the edge `{x, u}` into the other face and turn at `u`. -/
def next (F : List (List ℕ)) (s : St) : St :=
  let f1 := (F.filter fun t => t.contains s.2.1 && t.contains s.2.2 && t != s.1).headD []
  (f1, s.2.2, (f1.filter fun z => z != s.2.1 && z != s.2.2).headD 0)

def states (F : List (List ℕ)) : List St :=
  F.flatMap fun f => f.flatMap fun x => (f.filter (· != x)).map fun u => (f, x, u)

/-- The orbit of `s` under `next`, with `fuel` steps. -/
def orbit (F : List (List ℕ)) : ℕ → St → List St
  | 0, _ => []
  | n + 1, s => s :: orbit F n (next F s)

/-- Count orbits by repeatedly removing the orbit of the first remaining state. -/
def countOrbits (F : List (List ℕ)) (fuel : ℕ) : ℕ → List St → ℕ
  | 0, _ => 0
  | _ + 1, [] => 0
  | k + 1, s :: rest =>
      let o := orbit F fuel s
      1 + countOrbits F fuel k (rest.filter fun t => !o.contains t)

/-- Directed strand orbits (twice the number of link components). -/
def medialOrbits (F : List (List ℕ)) : ℕ :=
  countOrbits F (states F).length (states F).length (states F)

def tet : List (List ℕ) := [[0, 1, 2], [0, 3, 1], [0, 2, 3], [1, 3, 2]]
/-- Two tetrahedra glued on `(0,1,2)`, the second mirrored: the triangular bipyramid. -/
def bipyramid : List (List ℕ) :=
  [[0, 3, 1], [0, 2, 3], [1, 3, 2], [0, 1, 103], [0, 103, 2], [1, 2, 103]]

/-- **The tetrahedron's medial link has 3 components** (the Borromean rings). -/
theorem tet_components : medialOrbits tet = 2 * 3 := by decide +kernel

/-- **Two tetrahedra glued on one face: the medial link is a knot.** -/
theorem bipyramid_knot : medialOrbits bipyramid = 2 * 1 ∧ bipyramid.length * 3 / 2 = 9 := by
  decide +kernel

/-! ## C. What a Kron-exact step allows -/

/-- **A clique holds at most one vertex of an independent set.** -/
theorem clique_one_new {α : Type*} [DecidableEq α] (adj : α → α → Prop) (s N : Finset α)
    (hclique : ∀ a ∈ s, ∀ b ∈ s, a ≠ b → adj a b) (hind : ∀ a ∈ N, ∀ b ∈ N, a ≠ b → ¬ adj a b) :
    (s ∩ N).card ≤ 1 := by
  rw [Finset.card_le_one]
  intro a ha b hb
  by_contra hab
  simp only [Finset.mem_inter] at ha hb
  exact hind a ha.2 b hb.2 hab (hclique a ha.1 b hb.1 hab)

/-- **Fine cells are at most twice the old triangles they rest on.** If each fine tetrahedron is
sent to an old triangle that is one of its faces, and a triangle is a face of at most two
tetrahedra, then there are at most twice as many fine tetrahedra as old triangles. -/
theorem fine_cells_le {τ σ : Type*} [DecidableEq σ] (tets : Finset τ) (tris : Finset σ)
    (face : τ → σ) (hface : ∀ t ∈ tets, face t ∈ tris)
    (hfib : ∀ s ∈ tris, (tets.filter fun t => face t = s).card ≤ 2) :
    tets.card ≤ 2 * tris.card := by
  exact Finset.card_le_mul_card_image_of_maps_to hface 2 hfib


/-! ## Selection rule on Bring: type-matched gluing has lower resistance -/

/-- Edges of two coned Bring lifts glued on `(12, 2, 1)` with the second copy's `12, 2` swapped
onto `2, 12` (vertex types `5 ↔ 10` mismatched); second copy's other vertices are `25 + x`. -/
def mismatchEdges : List (ℕ × ℕ) :=
  [(7, 17), (4, 9), (3, 13), (5, 10), (8, 9), (0, 5), (5, 19), (0, 14),
    (1, 15), (1, 24), (5, 12), (9, 10), (0, 7), (2, 4), (3, 24), (14, 24),
    (1, 8), (7, 12), (16, 24), (3, 8), (20, 24), (5, 23), (1, 19), (7, 23),
    (5, 7), (0, 2), (3, 19), (4, 18), (1, 3), (1, 12), (10, 24), (2, 20),
    (12, 24), (3, 21), (5, 18), (4, 20), (23, 24), (9, 16), (10, 17), (1, 14),
    (2, 13), (6, 22), (5, 11), (3, 23), (4, 22), (8, 13), (1, 7), (2, 6),
    (0, 18), (7, 11), (2, 24), (3, 7), (6, 24), (4, 6), (4, 24), (8, 15),
    (2, 8), (8, 24), (10, 21), (9, 23), (19, 24), (6, 17), (3, 9), (5, 6),
    (4, 8), (21, 24), (1, 2), (0, 13), (10, 23), (1, 20), (11, 22), (6, 10),
    (3, 11), (4, 10), (0, 6), (10, 16), (11, 15), (2, 12), (0, 24), (11, 24),
    (6, 12), (15, 24), (4, 21), (9, 11), (5, 22), (8, 21), (10, 18), (9, 20),
    (0, 17), (11, 17), (17, 24), (6, 14), (7, 13), (4, 14), (0, 1), (8, 14),
    (10, 11), (5, 24), (9, 22), (0, 19), (2, 16), (11, 19), (6, 16), (7, 15),
    (18, 24), (7, 24), (22, 24), (3, 20), (8, 16), (9, 15), (9, 24), (11, 21),
    (2, 18), (13, 24), (32, 42), (29, 34), (28, 38), (30, 35), (33, 34), (25, 30),
    (30, 44), (25, 39), (1, 40), (1, 49), (30, 2), (34, 35), (25, 32), (12, 29),
    (28, 49), (39, 49), (1, 33), (32, 2), (41, 49), (28, 33), (45, 49), (30, 48),
    (1, 44), (32, 48), (30, 32), (25, 12), (28, 44), (29, 43), (1, 28), (1, 2),
    (35, 49), (12, 45), (2, 49), (28, 46), (30, 43), (29, 45), (48, 49), (34, 41),
    (35, 42), (1, 39), (12, 38), (31, 47), (30, 36), (28, 48), (29, 47), (33, 38),
    (1, 32), (12, 31), (25, 43), (32, 36), (12, 49), (28, 32), (31, 49), (29, 31),
    (29, 49), (33, 40), (12, 33), (33, 49), (35, 46), (34, 48), (44, 49), (31, 42),
    (28, 34), (30, 31), (29, 33), (46, 49), (1, 12), (25, 38), (35, 48), (1, 45),
    (36, 47), (31, 35), (28, 36), (29, 35), (25, 31), (35, 41), (36, 40), (12, 2),
    (25, 49), (36, 49), (31, 2), (40, 49), (29, 46), (34, 36), (30, 47), (33, 46),
    (35, 43), (34, 45), (25, 42), (36, 42), (42, 49), (31, 39), (32, 38), (29, 39),
    (25, 1), (33, 39), (35, 36), (30, 49), (34, 47), (25, 44), (12, 41), (36, 44),
    (31, 41), (32, 40), (43, 49), (32, 49), (47, 49), (28, 45), (33, 41), (34, 40),
    (34, 49), (36, 46), (12, 43), (38, 49)]

/-- Integer potentials (scaled by `D = 416338375877`), apex `24` driven, apex `49` grounded. -/
def mismatchPhi : List ℤ :=
  [51093322054, 34163782603, 38995447327, 53020612502, 53573470190,
    52721642365, 51495010297, 50942152609, 51793980434, 55121637268,
    55560353750, 55324156334, 29332117879, 52362180022, 51741188464,
    52612212409, 53548999047, 55457093375, 53378633482, 52441846844,
    50533752516, 56266689736, 56093913610, 55948993950, 68327565206,
    17234243152, 0, 0, 15306952704, 14754095016,
    15605922841, 16832554909, 17385412597, 16533584772, 13205927938,
    12767211456, 13003408872, 0, 15965385184, 16586376742,
    15715352797, 14778566159, 12870471831, 14948931724, 15885718362,
    17793812690, 12060875470, 12233651596, 12378571256, 0]

def mflow (v : ℕ) : ℤ :=
  (mismatchEdges.filter fun e => e.1 = v || e.2 = v).foldl
    (fun s e => s + (mismatchPhi.getD v 0 - mismatchPhi.getD (if e.1 = v then e.2 else e.1) 0)) 0

/-- **Mismatched gluing: resistance `68327565206 / 416338375877 ≈ 0.16412`.** Current `D` enters at
apex `24`, leaves at apex `49`, and Kirchhoff's law holds at the other 45 vertices. -/
theorem bring_mismatch :
    mflow 24 = 416338375877 ∧ mflow 49 = -416338375877 ∧ mismatchPhi.getD 49 1 = 0 ∧
      [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 25, 28, 29, 30, 31, 32, 33, 34, 35, 36, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48].all (fun v => mflow v == 0) = true ∧
      mismatchPhi.getD 24 0 = 68327565206 := by
  decide +kernel

/-- **The type-matched gluing has strictly lower resistance** (`#10450`, `bring_grounded`). -/
theorem matched_lt_mismatched :
    (5518385468 : ℚ) / 34586359859 < 68327565206 / 416338375877 := by norm_num

/-! ## Lazy refinement along one branch -/

/-- Refining only the cell that contains the collision point, `k` times by `1 → 4`, leaves
`1 + 3k` cells. -/
def lazyCells : ℕ → ℕ
  | 0 => 1
  | k + 1 => lazyCells k + 3

theorem lazy_cells (k : ℕ) : lazyCells k = 1 + 3 * k := by
  induction k with
  | zero => rfl
  | succ k ih => simp [lazyCells, ih]; ring

end QOU.Brings.GluedSphere
