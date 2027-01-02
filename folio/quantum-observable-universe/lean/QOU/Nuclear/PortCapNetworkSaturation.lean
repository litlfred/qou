/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Combinatorics.SimpleGraph.DegreeSum

/-!
# Saturation of the port cap on a whole network, at equal bond energies

Premise P2 of `conj:three-strand-port-cap`, on the production network rather than at one
nucleon. The nucleons are the vertices of a finite simple graph `G`; a *placement* is a set of
occupied bonds, a subgraph `H ≤ G` (one strand pair per bond, P1), in which every nucleon has at
most `b` occupied bonds (the port budget). When every occupied bond lowers the energy by the same
amount, the placements of lowest energy are those with the most occupied bonds.

* `two_mul_card_le_sum_min`: every placement has `2·|E(H)| ≤ Σ_v min(b, deg_G v)`.
* `saturated_of_maximal`: if some placement gives every nucleon `min(b, deg_G v)` occupied bonds,
  then every placement with the most occupied bonds does too. This is P2 at equal bond energies.
* `isLowest_iff_maximal`: with one bond energy `ε > 0`, over an ordered commutative ring, a
  placement has the lowest energy `-|E(H)|·ε` exactly when it has the most occupied bonds.
* `completeGraph_four_saturated`: on `K₄` (the ⁴He cluster) with `b = 3` the full graph is a
  saturated placement, so the premise of `saturated_of_maximal` is met there.

P1 and the budget, from colour neutrality of an isolated bond (`3 ∣ o - i` at each end):

* `two_le_ports_of_neutral`: an occupied neutral bond uses at least two ports at each end.
* `card_le_three_of_ports`: with six ports, at most three occupied bonds, and with exactly three
  each uses two ports, which `one_each_way_of_neutral` makes one strand each way.

No measured value enters. What is not proved: that a saturated placement exists on the larger
production clusters (checked by computation, not here), and anything about unequal bond energies,
where P2 fails (see `PortCapRestated`).
-/

set_option autoImplicit false

namespace QOU.Nuclear.PortCapNetworkSaturation

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- A placement: a subgraph of `G` in which every vertex has at most `b` edges. -/
def IsPlacement (G H : SimpleGraph V) [DecidableRel G.Adj] [DecidableRel H.Adj] (b : ℕ) : Prop :=
  H ≤ G ∧ ∀ v, H.degree v ≤ b

/-- A placement is saturated when every vertex has `min(b, deg_G v)` edges. -/
def IsSaturated (G H : SimpleGraph V) [DecidableRel G.Adj] [DecidableRel H.Adj] (b : ℕ) : Prop :=
  ∀ v, H.degree v = min b (G.degree v)

theorem degree_le_of_le {G H : SimpleGraph V} [DecidableRel G.Adj] [DecidableRel H.Adj]
    (h : H ≤ G) (v : V) : H.degree v ≤ G.degree v := by
  rw [← SimpleGraph.card_neighborFinset_eq_degree, ← SimpleGraph.card_neighborFinset_eq_degree]
  refine card_le_card fun u hu => ?_
  rw [SimpleGraph.mem_neighborFinset] at hu ⊢
  exact h hu

theorem degree_le_min {G H : SimpleGraph V} [DecidableRel G.Adj] [DecidableRel H.Adj] {b : ℕ}
    (hp : IsPlacement G H b) (v : V) : H.degree v ≤ min b (G.degree v) :=
  le_min (hp.2 v) (degree_le_of_le hp.1 v)

/-- Every placement has `2·|E(H)| ≤ Σ_v min(b, deg_G v)`. -/
theorem two_mul_card_le_sum_min {G H : SimpleGraph V} [DecidableRel G.Adj] [DecidableRel H.Adj]
    {b : ℕ} (hp : IsPlacement G H b) :
    2 * #H.edgeFinset ≤ ∑ v, min b (G.degree v) := by
  rw [← SimpleGraph.sum_degrees_eq_twice_card_edges]
  exact sum_le_sum fun v _ => degree_le_min hp v

theorem two_mul_card_of_saturated {G H : SimpleGraph V} [DecidableRel G.Adj] [DecidableRel H.Adj]
    {b : ℕ} (hs : IsSaturated G H b) :
    2 * #H.edgeFinset = ∑ v, min b (G.degree v) := by
  rw [← SimpleGraph.sum_degrees_eq_twice_card_edges]
  exact sum_congr rfl fun v _ => hs v

/-- **P2 at equal bond energies.** If some placement is saturated, every placement with the most
edges is saturated. -/
theorem saturated_of_maximal {G H H₀ : SimpleGraph V} [DecidableRel G.Adj] [DecidableRel H.Adj]
    [DecidableRel H₀.Adj] {b : ℕ} (hp : IsPlacement G H b) (hp₀ : IsPlacement G H₀ b)
    (hs₀ : IsSaturated G H₀ b) (hmax : #H₀.edgeFinset ≤ #H.edgeFinset) : IsSaturated G H b := by
  have hsum : ∑ v, H.degree v = ∑ v, min b (G.degree v) := by
    refine le_antisymm ?_ ?_
    · rw [SimpleGraph.sum_degrees_eq_twice_card_edges]; exact two_mul_card_le_sum_min hp
    · rw [SimpleGraph.sum_degrees_eq_twice_card_edges, ← two_mul_card_of_saturated hs₀]
      omega
  intro v
  exact (sum_eq_sum_iff_of_le fun w _ => degree_le_min hp w).1 hsum v (mem_univ v)

/-- With one bond energy `ε > 0`, a lower energy `-|E(H)|·ε` is the same as more edges. -/
theorem energy_le_iff {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {ε : K}
    (hε : 0 < ε) (m n : ℕ) : -((m : K) * ε) ≤ -((n : K) * ε) ↔ n ≤ m := by
  rw [neg_le_neg_iff, mul_le_mul_iff_of_pos_right hε, Nat.cast_le]

/-- **Lowest energy is most edges.** Among placements, with one bond energy `ε > 0`, `H` has
energy at most that of every placement exactly when it has at least as many edges as every
placement. -/
theorem isLowest_iff_maximal {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {ε : K} (hε : 0 < ε) (G H : SimpleGraph V) [DecidableRel G.Adj] [DecidableRel H.Adj] (b : ℕ) :
    (∀ (H' : SimpleGraph V) [DecidableRel H'.Adj], IsPlacement G H' b →
        -((#H.edgeFinset : K) * ε) ≤ -((#H'.edgeFinset : K) * ε)) ↔
      (∀ (H' : SimpleGraph V) [DecidableRel H'.Adj], IsPlacement G H' b →
        #H'.edgeFinset ≤ #H.edgeFinset) := by
  constructor
  · intro h H' _ hp; exact (energy_le_iff hε _ _).1 (h H' hp)
  · intro h H' _ hp; exact (energy_le_iff hε _ _).2 (h H' hp)

/-- **P2 from lowest energy.** At one bond energy `ε > 0`, if a saturated placement exists, every
placement of lowest energy is saturated. -/
theorem saturated_of_lowest {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {ε : K} (hε : 0 < ε) {G H H₀ : SimpleGraph V} [DecidableRel G.Adj] [DecidableRel H.Adj]
    [DecidableRel H₀.Adj] {b : ℕ} (hp : IsPlacement G H b) (hp₀ : IsPlacement G H₀ b)
    (hs₀ : IsSaturated G H₀ b)
    (hlow : ∀ (H' : SimpleGraph V) [DecidableRel H'.Adj], IsPlacement G H' b →
        -((#H.edgeFinset : K) * ε) ≤ -((#H'.edgeFinset : K) * ε)) :
    IsSaturated G H b :=
  saturated_of_maximal hp hp₀ hs₀ ((isLowest_iff_maximal hε G H b).1 hlow H₀ hp₀)

/-- On `K₄` (the ⁴He cluster) with budget `3`, the whole graph is a saturated placement. -/
theorem completeGraph_four_saturated :
    IsPlacement (⊤ : SimpleGraph (Fin 4)) ⊤ 3 ∧ IsSaturated (⊤ : SimpleGraph (Fin 4)) ⊤ 3 := by
  have hd : ∀ v : Fin 4, (⊤ : SimpleGraph (Fin 4)).degree v = 3 := by decide
  exact ⟨⟨le_rfl, fun v => (hd v).le⟩, fun v => by rw [hd v]; rfl⟩

/-! ## P1 and the budget three from colour neutrality

A bond uses `o` outgoing and `i` incoming ports of the density web at one end. Read as an
isolated bond, it is colour-neutral: `3 ∣ o - i`. -/

/-- A neutral bond that uses any port uses at least two. -/
theorem two_le_ports_of_neutral {o i : ℕ} (hn : (3 : ℤ) ∣ (o : ℤ) - i) (h : 1 ≤ o + i) :
    2 ≤ o + i := by
  by_contra hc
  obtain ⟨k, hk⟩ := hn
  omega

/-- A neutral bond with exactly two ports has one strand each way. -/
theorem one_each_way_of_neutral {o i : ℕ} (hn : (3 : ℤ) ∣ (o : ℤ) - i) (h : o + i = 2) :
    o = 1 ∧ i = 1 := by
  obtain ⟨k, hk⟩ := hn
  omega

/-- **The budget.** If the occupied bonds `S` of a nucleon each use at least two of its six ports,
there are at most three of them, and with exactly three each uses exactly two. -/
theorem card_le_three_of_ports {ι : Type*} {S : Finset ι} (p : ι → ℕ) (hp : ∀ j ∈ S, 2 ≤ p j)
    (htot : ∑ j ∈ S, p j ≤ 6) : #S ≤ 3 ∧ (#S = 3 → ∀ j ∈ S, p j = 2) := by
  have hlow : 2 * #S ≤ ∑ j ∈ S, p j := by
    rw [mul_comm, ← smul_eq_mul, ← sum_const]; exact sum_le_sum hp
  refine ⟨by omega, fun h3 j hj => ?_⟩
  have heq : ∑ j ∈ S, p j = ∑ _j ∈ S, 2 := by
    refine le_antisymm ?_ (sum_le_sum hp)
    rw [sum_const, smul_eq_mul, h3]; omega
  exact le_antisymm ((sum_eq_sum_iff_of_le hp).1 heq.symm j hj ▸ le_rfl) (hp j hj)

end QOU.Nuclear.PortCapNetworkSaturation
