/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Clique

/-!
# QOU.Nuclear.PortRuleBondCountBound — what port rule P1 allows a bond graph

Port rule P1 (`QOU.Nuclear.ThreeStrandPortCapDerivation`): a nucleon has three quark strands and
each strand carries at most one bond, so in a bond graph every nucleon has degree at most three.
Two purely combinatorial consequences, used by the probe
`computations/probes/strong_deficit_cluster_cycles/` (preregistration A2-T1, A2-T2):

* `two_mul_card_edges_le` (A2-T1): a graph with all degrees at most three on `A` vertices has
  `2 · |E| ≤ 3 · A` (handshake). So a P1 bond graph has at most `⌊3A/2⌋` bonds: the bond
  network alone gives at most three halves of a bond per nucleon.
* `mem_of_adj_of_clique_four` (A2-T2): a four-clique (the α tetrahedron K₄) in such a graph is
  saturated. Every neighbour of one of its vertices lies inside it, so it bonds to nothing else.

No measured value enters. The statements are about graphs only; whether a bond's readout is one
`ln[2]_q` (bare-cell additivity) is a separate, computed fact and is not assumed here.
-/

set_option autoImplicit false

namespace QOU.Nuclear.PortRuleBondCountBound

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]

omit [DecidableEq V] in
/-- **A2-T1.** If every vertex has degree at most three, then `2 · |E| ≤ 3 · |V|`. -/
theorem two_mul_card_edges_le (h : ∀ v, G.degree v ≤ 3) :
    2 * G.edgeFinset.card ≤ 3 * Fintype.card V := by
  rw [← G.sum_degrees_eq_twice_card_edges]
  calc ∑ v, G.degree v ≤ ∑ _v : V, 3 := Finset.sum_le_sum fun v _ => h v
    _ = 3 * Fintype.card V := by rw [Finset.sum_const, Finset.card_univ, smul_eq_mul, mul_comm]

/-- **A2-T2.** In a graph with all degrees at most three, a four-clique has no edge leaving it. -/
theorem mem_of_adj_of_clique_four (h : ∀ v, G.degree v ≤ 3) (S : Finset V) (hS : S.card = 4)
    (hc : G.IsClique (S : Set V)) {v w : V} (hv : v ∈ S) (hadj : G.Adj v w) : w ∈ S := by
  by_contra hw
  have hsub : insert w (S.erase v) ⊆ G.neighborFinset v := by
    intro x hx
    rw [Finset.mem_insert] at hx
    rcases hx with rfl | hx
    · exact (G.mem_neighborFinset v x).2 hadj
    · obtain ⟨hxv, hxS⟩ := Finset.mem_erase.1 hx
      exact (G.mem_neighborFinset v x).2 (hc (Finset.mem_coe.2 hv) (Finset.mem_coe.2 hxS) (Ne.symm hxv))
  have hnot : w ∉ S.erase v := fun hm => hw (Finset.mem_of_mem_erase hm)
  have hcard : (insert w (S.erase v)).card = 4 := by
    rw [Finset.card_insert_of_notMem hnot, Finset.card_erase_of_mem hv, hS]
  have hle := Finset.card_le_card hsub
  rw [hcard, G.card_neighborFinset_eq_degree] at hle
  have := h v
  omega

end QOU.Nuclear.PortRuleBondCountBound
