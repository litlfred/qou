import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel

/-!
# Counting up-tetrahedra of the FCC lattice

Proposal P2 of `docs/audits/2026-12-02-adversarial-gaps-doc-review.md` (issue #10854).

The up-tetrahedron with base `v ∈ ℤ³` is `t₊(v) = {v, v+(1,1,0), v+(1,0,1), v+(0,1,1)}`.
Proved here, with no hypothesis on the parity of `v` (so it holds for every translate in `ℤ³`, in
particular on the FCC sublattice `x + y + z ≡ 0 (mod 2)`):

* `card_verts` : each `t₊(v)` has 4 vertices.
* `mem_verts_iff_base` : a point `p` lies in `t₊(w)` exactly for the four bases
  `w ∈ {p, p−(1,1,0), p−(1,0,1), p−(0,1,1)}`.
* `eq_of_two_common_vertices` : two up-tetrahedra that share two distinct points are equal. So
  distinct up-tetrahedra share no edge and no face (they meet in at most one vertex).
* `card_upTets_le` : for a finite site set `X`, the number of up-tetrahedra with all four vertices
  in `X` is at most `|X|` (`T ≤ A`).
* `card_upFaces` : their triangular faces number exactly `4·T` (`F = 4T`).
* `card_edges_le_of_degree_le_six` : a simple graph whose vertices have degree at most `6` has at
  most `3·|V|` edges (`E ≤ 3A`, handshaking).

**What this does not do.** It does not discharge the port-cap premise of the heavy-binding table
(ACCURACY.md, Table 3.2c, Conditional). Why each nucleon has 6 usable strand ports, why only
up-tetrahedra count, and why the binding count uses these cells at all, remain assumptions.
-/

namespace QOU.Nuclear.FccUpTetrahedraCounting

open Finset

/-- A point of `ℤ³`. -/
abbrev Pt := ℤ × ℤ × ℤ

/-- Offsets of the up-tetrahedron from its base. -/
def offsets : Finset Pt := {(0, 0, 0), (1, 1, 0), (1, 0, 1), (0, 1, 1)}

theorem card_offsets : offsets.card = 4 := by decide

/-- Vertices of the up-tetrahedron `t₊(v)`. -/
def verts (v : Pt) : Finset Pt := offsets.map (addLeftEmbedding v)

theorem mem_verts {v p : Pt} : p ∈ verts v ↔ p - v ∈ offsets := by
  simp only [verts, mem_map, addLeftEmbedding_apply]
  constructor
  · rintro ⟨s, hs, rfl⟩; simpa using hs
  · intro h; exact ⟨p - v, h, add_sub_cancel v p⟩

theorem card_verts (v : Pt) : (verts v).card = 4 := by
  simp [verts, card_offsets]

theorem self_mem_verts (v : Pt) : v ∈ verts v := by
  rw [mem_verts, sub_self]; decide

/-- `p ∈ t₊(w)` iff `w` is one of the four bases `p − s`, `s ∈ offsets`. -/
theorem mem_verts_iff_base {p w : Pt} : p ∈ verts w ↔ w ∈ offsets.image (fun s => p - s) := by
  rw [mem_verts, mem_image]
  constructor
  · intro h; exact ⟨p - w, h, sub_sub_cancel p w⟩
  · rintro ⟨s, hs, rfl⟩; simpa [sub_sub_cancel] using hs

/-- Each point lies in exactly four up-tetrahedra. -/
theorem card_bases (p : Pt) : (offsets.image (fun s => p - s)).card = 4 := by
  rw [card_image_of_injective _ (fun a b h => by simpa using h), card_offsets]

/-- A nonzero difference of two offsets determines the pair. -/
theorem offsets_diff_inj :
    ∀ s ∈ offsets, ∀ t ∈ offsets, ∀ s' ∈ offsets, ∀ t' ∈ offsets,
      s ≠ t → s - t = s' - t' → s = s' := by
  decide

/-- Two up-tetrahedra sharing two distinct points are equal. -/
theorem eq_of_two_common_vertices {a b w w' : Pt} (hab : a ≠ b)
    (ha : a ∈ verts w) (hb : b ∈ verts w) (ha' : a ∈ verts w') (hb' : b ∈ verts w') :
    w = w' := by
  rw [mem_verts] at ha hb ha' hb'
  have hst : a - w ≠ b - w := fun h => hab (by simpa using h)
  have hd : (a - w) - (b - w) = (a - w') - (b - w') := by abel
  have h := offsets_diff_inj _ ha _ hb _ ha' _ hb' hst hd
  exact sub_right_injective h

/-- The up-tetrahedra with all four vertices in `X`, indexed by their bases. -/
def upTets (X : Finset Pt) : Finset Pt := X.filter (fun w => verts w ⊆ X)

/-- Every base whose tetrahedron lies in `X` is counted by `upTets X`. -/
theorem mem_upTets {X : Finset Pt} {w : Pt} : w ∈ upTets X ↔ verts w ⊆ X := by
  simp only [upTets, mem_filter, and_iff_right_iff_imp]
  intro h; exact h (self_mem_verts w)

/-- `T ≤ A`. -/
theorem card_upTets_le (X : Finset Pt) : (upTets X).card ≤ X.card :=
  card_filter_le _ _

/-- Triangular faces of `t₊(w)`. -/
def faces (w : Pt) : Finset (Finset Pt) := (verts w).powersetCard 3

theorem card_faces (w : Pt) : (faces w).card = 4 := by
  simp [faces, card_verts]

/-- Faces of distinct up-tetrahedra are distinct. -/
theorem faces_disjoint {w w' : Pt} (h : w ≠ w') : Disjoint (faces w) (faces w') := by
  rw [Finset.disjoint_left]
  intro f hf hf'
  simp only [faces, mem_powersetCard] at hf hf'
  obtain ⟨a, ha, b, hb, hab⟩ := one_lt_card.mp (by omega : 1 < f.card)
  exact h (eq_of_two_common_vertices hab (hf.1 ha) (hf.1 hb) (hf'.1 ha) (hf'.1 hb))

/-- All faces of the up-tetrahedra in `X`. -/
def upFaces (X : Finset Pt) : Finset (Finset Pt) := (upTets X).biUnion faces

/-- `F = 4T`. -/
theorem card_upFaces (X : Finset Pt) : (upFaces X).card = 4 * (upTets X).card := by
  rw [upFaces, card_biUnion (fun w _ w' _ h => faces_disjoint h)]
  simp [card_faces, mul_comm]

/-- `E ≤ 3A`: handshaking with at most six ports per vertex. -/
theorem card_edges_le_of_degree_le_six {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (hdeg : ∀ v, G.degree v ≤ 6) :
    G.edgeFinset.card ≤ 3 * Fintype.card V := by
  have hsum := G.sum_degrees_eq_twice_card_edges
  have hle : ∑ v, G.degree v ≤ ∑ _v : V, 6 := sum_le_sum (fun v _ => hdeg v)
  simp only [sum_const, card_univ, smul_eq_mul] at hle
  omega

end QOU.Nuclear.FccUpTetrahedraCounting
