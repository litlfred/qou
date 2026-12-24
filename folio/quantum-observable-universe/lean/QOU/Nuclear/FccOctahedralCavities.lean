import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.Card
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Group.Embedding

/-!
# Octahedral cavities of the FCC binding complex

Bean `qou-h1e0`, audit `docs/audits/2026-12-05-octahedral-cavities-strong-deficit.md`.

The production nuclear-binding complex (`tetrahedral-simplicial-nuclear-binding`) keeps the
nearest-neighbour (NN) edges, triangles and tetrahedra of an FCC cluster, that is, the clique
complex of the NN contact graph up to dimension 3. The FCC lattice
`Λ = {x ∈ ℤ³ : x₁ + x₂ + x₃ even}` is tiled by regular tetrahedra **and** regular octahedra
(the tetrahedral–octahedral honeycomb). This file proves, for the octahedron centred at an
odd-sum point `c`:

* `octVerts_mem_fcc` : its six vertices `c ± eᵢ` lie in `Λ`.
* `octOffsets_adj_or_opp` : two distinct vertices are either NN (squared distance 2) or
  opposite (squared distance 4, `t = -s`). So all 8 faces are NN triangles of the clique
  complex, while the octahedron itself is **not** a clique: the clique complex leaves its
  interior empty (`octahedron_not_clique`).
* `card_octCentres` : every FCC site lies in exactly six octahedra.

and, for the star of one site (its 12 NN neighbours `nbrs`):

* `card_nbrs` : 12 edges at a site;
* `card_starTriangles` : 24 NN triangles at a site (NN pairs of neighbours);
* `card_starTets` : 8 NN tetrahedra at a site (NN triangles of neighbours).

Each `d`-cell is shared by its `d + 1` vertices (`6` for an octahedron), so the Euler
characteristic per site of the clique complex is `1 − 12/2 + 24/3 − 8/4 = 1`, not `0`
(`euler_density_clique`), while adding the octahedra gives `1 − 6 + 8 − 2 − 1 = 0`
(`euler_density_with_octahedra`). In words: the clique complex used by the binding sum has one
empty octahedral cavity per bulk site, so it is not a triangulation of the cluster. A Turaev–Viro
state sum (cited by the binding proposition for its gluing) is defined on a triangulation.

**What this does not do.** It does not say what an octahedron should weigh in the binding sum.
The readings O-a … O-c in `computations/probes/strong_deficit_octahedral_cells/` are a labelled
family; none is adopted. The exact cluster identity `χ(K_A) = 1 + O_A` is checked by exact
integer counts for every `A ≤ 300` in that probe, not proved here for general `A`.
-/

namespace QOU.Nuclear.FccOctahedralCavities

open Finset

/-- A point of `ℤ³`. -/
abbrev Pt := ℤ × ℤ × ℤ

/-- Squared Euclidean distance on `ℤ³`. -/
def sqDist (a b : Pt) : ℤ :=
  (a.1 - b.1) ^ 2 + (a.2.1 - b.2.1) ^ 2 + (a.2.2 - b.2.2) ^ 2

/-- Coordinate sum, whose parity defines the FCC lattice. -/
def csum (a : Pt) : ℤ := a.1 + a.2.1 + a.2.2

/-- The six unit vectors `± eᵢ`: the vertices of the octahedron centred at the origin. -/
def octOffsets : Finset Pt :=
  {(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)}

theorem card_octOffsets : octOffsets.card = 6 := by decide

/-- Vertices of the octahedron centred at `c`. -/
def octVerts (c : Pt) : Finset Pt := octOffsets.map (addLeftEmbedding c)

theorem card_octVerts (c : Pt) : (octVerts c).card = 6 := by
  simp [octVerts, card_octOffsets]

theorem mem_octVerts {c p : Pt} : p ∈ octVerts c ↔ p - c ∈ octOffsets := by
  simp only [octVerts, mem_map, addLeftEmbedding_apply]
  constructor
  · rintro ⟨s, hs, rfl⟩; simpa using hs
  · intro h; exact ⟨p - c, h, add_sub_cancel c p⟩

theorem csum_add (a b : Pt) : csum (a + b) = csum a + csum b := by
  simp only [csum, Prod.fst_add, Prod.snd_add]; ring

theorem octOffsets_csum_odd : ∀ s ∈ octOffsets, csum s % 2 = 1 ∨ csum s % 2 = -1 := by
  decide

/-- The octahedron centred at an odd-sum point has all six vertices in the FCC lattice. -/
theorem octVerts_mem_fcc {c p : Pt} (hc : csum c % 2 = 1) (hp : p ∈ octVerts c) :
    csum p % 2 = 0 := by
  rw [mem_octVerts] at hp
  have hs := octOffsets_csum_odd _ hp
  have hpc : p = (p - c) + c := by abel
  rw [hpc, csum_add]
  omega

theorem sqDist_sub (a b c : Pt) : sqDist (a - c) (b - c) = sqDist a b := by
  simp only [sqDist, Prod.fst_sub, Prod.snd_sub]; ring

/-- Two distinct vertices of an octahedron are NN (squared distance 2) or opposite
(squared distance 4, `t = -s`). -/
theorem octOffsets_adj_or_opp :
    ∀ s ∈ octOffsets, ∀ t ∈ octOffsets, s ≠ t →
      sqDist s t = 2 ∨ (sqDist s t = 4 ∧ t = -s) := by
  decide

/-- The same statement for the octahedron centred at any `c`. -/
theorem octVerts_adj_or_opp {c a b : Pt} (ha : a ∈ octVerts c) (hb : b ∈ octVerts c)
    (hab : a ≠ b) : sqDist a b = 2 ∨ (sqDist a b = 4 ∧ b - c = -(a - c)) := by
  rw [mem_octVerts] at ha hb
  have hne : a - c ≠ b - c := fun h => hab (sub_left_injective h)
  rw [← sqDist_sub a b c]
  exact octOffsets_adj_or_opp _ ha _ hb hne

/-- The octahedron is not a clique of the NN graph: opposite vertices are at squared distance 4.
So the clique complex never fills it. -/
theorem octahedron_not_clique (c : Pt) :
    ∃ a ∈ octVerts c, ∃ b ∈ octVerts c, sqDist a b = 4 := by
  refine ⟨c + (1, 0, 0), ?_, c + (-1, 0, 0), ?_, ?_⟩
  · rw [mem_octVerts]; simp [octOffsets]
  · rw [mem_octVerts]; simp [octOffsets]
  · simp [sqDist]

/-- `p` lies in the octahedron centred at `c` iff `c = p - s` for an offset `s`. -/
theorem mem_octVerts_iff_centre {p c : Pt} :
    p ∈ octVerts c ↔ c ∈ octOffsets.image (fun s => p - s) := by
  rw [mem_octVerts, mem_image]
  constructor
  · intro h; exact ⟨p - c, h, sub_sub_cancel p c⟩
  · rintro ⟨s, hs, rfl⟩; simpa [sub_sub_cancel] using hs

/-- Every point lies in exactly six octahedra. -/
theorem card_octCentres (p : Pt) : (octOffsets.image (fun s => p - s)).card = 6 := by
  rw [card_image_of_injective _ (fun a b h => by simpa using h), card_octOffsets]

/-! ## The star of one FCC site -/

/-- The 12 NN offsets of an FCC site. -/
def nbrs : Finset Pt :=
  {(1, 1, 0), (1, -1, 0), (-1, 1, 0), (-1, -1, 0),
   (1, 0, 1), (1, 0, -1), (-1, 0, 1), (-1, 0, -1),
   (0, 1, 1), (0, 1, -1), (0, -1, 1), (0, -1, -1)}

theorem card_nbrs : nbrs.card = 12 := by decide

theorem nbrs_sqDist_origin : ∀ s ∈ nbrs, sqDist s 0 = 2 := by decide

/-- NN triangles at the origin = NN pairs among its neighbours. -/
def starTriangles : Finset (Finset Pt) :=
  (nbrs.powersetCard 2).filter (fun e => ∀ a ∈ e, ∀ b ∈ e, a ≠ b → sqDist a b = 2)

/-- NN tetrahedra at the origin = NN triangles among its neighbours. -/
def starTets : Finset (Finset Pt) :=
  (nbrs.powersetCard 3).filter (fun f => ∀ a ∈ f, ∀ b ∈ f, a ≠ b → sqDist a b = 2)

theorem card_starTriangles : starTriangles.card = 24 := by decide

theorem card_starTets : starTets.card = 8 := by decide

/-- Euler characteristic per site of the NN clique complex (vertices, edges, triangles,
tetrahedra; a `d`-cell is shared by `d + 1` sites): `1`, not `0`. -/
theorem euler_density_clique :
    (1 : ℚ) - (nbrs.card : ℚ) / 2 + (starTriangles.card : ℚ) / 3 - (starTets.card : ℚ) / 4
      = 1 := by
  rw [card_nbrs, card_starTriangles, card_starTets]; norm_num

/-- With the six octahedra at a site (each shared by 6 sites) the density is `0`, as for a
tiling of space. -/
theorem euler_density_with_octahedra :
    (1 : ℚ) - (nbrs.card : ℚ) / 2 + (starTriangles.card : ℚ) / 3 - (starTets.card : ℚ) / 4
      - ((octOffsets.image (fun s => (0 : Pt) - s)).card : ℚ) / 6 = 0 := by
  rw [card_nbrs, card_starTriangles, card_starTets, card_octCentres]; norm_num

end QOU.Nuclear.FccOctahedralCavities
