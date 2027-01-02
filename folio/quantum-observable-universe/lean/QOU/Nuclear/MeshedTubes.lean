import Mathlib.Combinatorics.SimpleGraph.Coloring.Constructions
import Mathlib.Combinatorics.SimpleGraph.Walk.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# Gears on the colour tubes

Bodies that touch turn in opposite directions, and the full turn of a piece.

* `opposite_ring_even`: a closed chain of touching bodies that turn in opposite directions has even length,
  so a ring of an odd number jams.
* `three_jam`: three bodies that all touch cannot mesh.
* `row_meshes`: a row of any length meshes, so meshing by itself stops no growth.
* `turn_of_piece`: the exponent of the full turn of a piece against its members is a sum over all pairs.
* `rearranged_le`: the cheapest way to join ends by tubes never costs more than keeping two bodies apart.
* `gluon_between_singlets`: charges that vanish on two bodies give no energy between them.
-/

namespace QOU.Nuclear.MeshedTubes

section Mesh

variable {V : Type*} (G : SimpleGraph V)

/-- Turning directions of bodies, opposite wherever two touch. -/
def Meshes (turn : V → Bool) : Prop := ∀ ⦃i j⦄, G.Adj i j → turn i ≠ turn j

/-- A closed chain of meshed bodies has even length. -/
theorem opposite_ring_even {turn : V → Bool} (h : Meshes G turn) {i : V} (w : G.Walk i i) :
    Even w.length :=
  ((SimpleGraph.Coloring.mk turn fun {_ _} a => h a).even_length_iff_congr w).mpr Iff.rfl

/-- Three bodies that all touch cannot mesh. -/
theorem three_jam {turn : V → Bool} (h : Meshes G turn) {i j k : V} (ij : G.Adj i j)
    (jk : G.Adj j k) (ki : G.Adj k i) : False := by
  have a := h ij; have b := h jk; have c := h ki
  revert a b c
  cases turn i <;> cases turn j <;> cases turn k <;> decide

/-- If the direction is the type of a nucleon, two nucleons of one type do not touch. -/
theorem same_type_apart {turn : V → Bool} (h : Meshes G turn) {i j : V} (e : turn i = turn j) :
    ¬G.Adj i j := fun a => h a e

end Mesh

/-- A row of any length meshes. -/
theorem row_meshes (n : ℕ) : ∃ turn : Fin n → Bool, Meshes (SimpleGraph.pathGraph n) turn := by
  refine ⟨fun i => decide (i.val % 2 = 0), fun i j h e => ?_⟩
  rw [SimpleGraph.pathGraph_adj] at h
  have e' := decide_eq_decide.mp e
  omega

section Turn

variable {R ι : Type*}

/-- **The full turn of a piece is a sum over all its pairs.** `t i` is the charge of body `i` for one label. The square of
the whole charge minus the squares of the parts is the sum over all ordered pairs, touching or not. -/
theorem turn_of_piece [CommRing R] [DecidableEq ι] (s : Finset ι) (t : ι → R) :
    (∑ i ∈ s, t i) * (∑ i ∈ s, t i) - ∑ i ∈ s, t i * t i = ∑ p ∈ s.offDiag, t p.1 * t p.2 := by
  rw [Finset.sum_mul_sum, ← Finset.sum_product', ← Finset.diag_union_offDiag s,
    Finset.sum_union (Finset.disjoint_diag_offDiag s), Finset.sum_diag]
  ring

/-- **No gluon between two closed bodies.** The charges `b j` of one body add up to an operator that is zero on `v`. Then,
with equal strength for all pairs, the sum of all products of a charge `a i` of the other body with a charge `b j` is zero on `v`. -/
theorem gluon_between_singlets {A : Type*} [Ring A] {κ : Type*} (s : Finset ι) (u : Finset κ)
    (a : ι → A) (b : κ → A) (v : A) (hb : (∑ j ∈ u, b j) * v = 0) :
    (∑ i ∈ s, ∑ j ∈ u, a i * b j) * v = 0 := by
  rw [← Finset.sum_mul_sum, mul_assoc, hb, mul_zero]

end Turn

section Tubes

variable {W S : Type*} [LinearOrder S]

/-- **Rearranged tubes never cost more.** `tube` is the length of a way to join ends. If every way for two bodies apart is also
a way for the joined ones, the cheapest way for the joined ones costs at most as much. -/
theorem rearranged_le (tube : W → S) (apart joined : Finset W) (h : apart ⊆ joined)
    (ne : apart.Nonempty) :
    joined.inf' (ne.mono h) tube ≤ apart.inf' ne tube :=
  Finset.inf'_mono tube h ne

end Tubes

end QOU.Nuclear.MeshedTubes
