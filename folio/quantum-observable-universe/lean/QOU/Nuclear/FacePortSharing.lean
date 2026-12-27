/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Nat.Choose.Basic

/-!
# QOU.Nuclear.FacePortSharing — faces carried by at most three bonds per nucleon

Bean qou-6ldx; probe `computations/probes/face_port_sharing/`. If a face is carried only
when its three bonds are occupied, and each nucleon occupies at most three bonds
(`QOU.Nuclear.NeutralBondBudget`), the carried faces are the triangles of a graph of
maximum degree three. This file proves that such a graph has at most as many triangles as
vertices: a vertex lies in at most `(degree choose 2) ≤ 3` triangles, and every triangle
has three vertices.
-/

open Finset SimpleGraph

namespace QOU.Nuclear.FacePortSharing

variable {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]

/-- The triangles (faces): three-element vertex sets whose vertices are pairwise adjacent. -/
def triangles : Finset (Finset V) :=
  (univ.powersetCard 3).filter fun s => ∀ a ∈ s, ∀ b ∈ s, a ≠ b → G.Adj a b

/-- The triangles through a vertex. -/
def trianglesAt (v : V) : Finset (Finset V) := (triangles G).filter (v ∈ ·)

/-- A vertex lies in at most `degree choose 2` triangles: removing the vertex from a triangle
leaves two of its neighbours, and this is injective. -/
theorem card_trianglesAt_le (v : V) : #(trianglesAt G v) ≤ (G.degree v).choose 2 := by
  rw [← card_neighborFinset_eq_degree, ← card_powersetCard]
  refine card_le_card_of_injOn (fun s => s.erase v) ?_ ?_
  · intro s hs
    simp only [trianglesAt, triangles, coe_filter, Set.mem_setOf_eq, mem_filter,
      mem_powersetCard] at hs
    obtain ⟨⟨⟨-, hcard⟩, hadj⟩, hv⟩ := hs
    rw [mem_coe, mem_powersetCard]
    refine ⟨fun w hw => ?_, by rw [card_erase_of_mem hv, hcard]⟩
    rw [mem_neighborFinset]
    exact hadj v hv w (mem_of_mem_erase hw) (ne_of_mem_erase hw).symm
  · intro s hs t ht hst
    simp only [trianglesAt, coe_filter, Set.mem_setOf_eq] at hs ht
    simpa [insert_erase hs.2, insert_erase ht.2] using congrArg (insert v) hst

/-- Every vertex of degree at most three lies in at most three triangles. -/
theorem card_trianglesAt_le_three (v : V) (h : G.degree v ≤ 3) : #(trianglesAt G v) ≤ 3 :=
  (card_trianglesAt_le G v).trans
    ((Nat.choose_le_choose 2 h).trans (by decide))

/-- Double counting: each triangle has three vertices. -/
theorem sum_card_trianglesAt : ∑ v, #(trianglesAt G v) = 3 * #(triangles G) := by
  simp only [trianglesAt, card_filter]
  rw [sum_comm]
  have : ∀ s ∈ triangles G, (∑ v : V, if v ∈ s then 1 else 0) = 3 := by
    intro s hs
    rw [← card_filter, filter_mem_eq_inter, univ_inter]
    exact (mem_powersetCard.1 (mem_filter.1 hs).1).2
  rw [sum_congr rfl this, sum_const, smul_eq_mul, mul_comm]

/-- **A graph of maximum degree three has at most as many triangles as vertices.** -/
theorem card_triangles_le_card (h : ∀ v, G.degree v ≤ 3) :
    #(triangles G) ≤ Fintype.card V := by
  have hsum : ∑ v, #(trianglesAt G v) ≤ ∑ _v : V, 3 :=
    sum_le_sum fun v _ => card_trianglesAt_le_three G v (h v)
  rw [sum_card_trianglesAt, sum_const, card_univ, smul_eq_mul] at hsum
  omega

end QOU.Nuclear.FacePortSharing
