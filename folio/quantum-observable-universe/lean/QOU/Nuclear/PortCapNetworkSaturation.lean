/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Tactic.Linarith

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
  It is the graph form of `PortSaturation.saturated_of_ge_full` (where every nucleon gets `b`),
  extended to nucleons of degree below `b`. The budget three itself is `NeutralBondBudget`.
* `isLowest_iff_maximal`: with one bond energy `ε > 0`, over an ordered commutative ring, a
  placement has the lowest energy `-|E(H)|·ε` exactly when it has the most occupied bonds.
* `completeGraph_four_saturated`: on `K₄` (the ⁴He cluster) with `b = 3` the full graph is a
  saturated placement, so the premise of `saturated_of_maximal` is met there.

When no saturated placement exists, and unequal bond energies:

* `not_saturated_of_odd`: if `Σ_v min(b, deg_G v)` is odd there is no saturated placement; with
  `b = 3` this rules out every cluster of odd size whose nucleons all have three or more bonds.
* `sixCluster_not_saturated`: the six-nucleon production cluster has none either, although its
  total is even: its four nucleons of degree three force four bonds on nucleon `0`.
* `saturated_of_maximal_weight`: with bond energies in `[m, M]`, `0 < m`, and a saturated
  placement of `N` bonds, `(N - 1)·M < N·m` makes every placement of largest weight saturated.

No measured value enters. What is not proved: that a saturated placement exists on the even
production clusters beyond `⁴He` (found by exact integer search for `A = 8, 10, …, 60`, not in
Lean), and P2 for unequal energies outside the window above.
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

/-! ## When no saturated placement exists -/

/-- **Parity.** If `Σ_v min(b, deg_G v)` is odd, no placement is saturated: the degrees of a
saturated placement add up to twice its number of edges. On a cluster of odd size where every
nucleon has at least three bonds, `b = 3` gives the odd total `3·A`. -/
theorem not_saturated_of_odd {G H : SimpleGraph V} [DecidableRel G.Adj] [DecidableRel H.Adj]
    {b : ℕ} (hodd : Odd (∑ v, min b (G.degree v))) : ¬ IsSaturated G H b := by
  intro hs
  rw [← two_mul_card_of_saturated hs] at hodd
  exact Nat.not_even_iff_odd.2 hodd (even_two_mul _)

/-- If the `H`-degree of `v` equals its `G`-degree and `H ≤ G`, every `G`-neighbour of `v` is an
`H`-neighbour. -/
theorem adj_of_degree_eq {G H : SimpleGraph V} [DecidableRel G.Adj] [DecidableRel H.Adj]
    (hle : H ≤ G) {v u : V} (hd : H.degree v = G.degree v) (hu : G.Adj v u) : H.Adj v u := by
  have hsub : H.neighborFinset v ⊆ G.neighborFinset v := fun w hw => by
    rw [SimpleGraph.mem_neighborFinset] at hw ⊢; exact hle hw
  have heq : H.neighborFinset v = G.neighborFinset v :=
    eq_of_subset_of_card_le hsub (by
      rw [SimpleGraph.card_neighborFinset_eq_degree, SimpleGraph.card_neighborFinset_eq_degree, hd])
  have : u ∈ G.neighborFinset v := (SimpleGraph.mem_neighborFinset _ _ _).2 hu
  rw [← heq] at this
  exact (SimpleGraph.mem_neighborFinset _ _ _).1 this

/-- The six-nucleon production cluster: nucleons `0` and `1` are joined to everything, and the
other four form the two bonds `2–3` and `4–5`. -/
def sixCluster : SimpleGraph (Fin 6) :=
  SimpleGraph.fromEdgeSet {s(0, 1), s(0, 2), s(0, 3), s(0, 4), s(0, 5), s(1, 2), s(1, 3),
    s(1, 4), s(1, 5), s(2, 3), s(4, 5)}

instance : DecidableRel sixCluster.Adj := fun a b => by
  unfold sixCluster; infer_instance

theorem sixCluster_degree :
    sixCluster.degree 0 = 5 ∧ sixCluster.degree 2 = 3 ∧ sixCluster.degree 3 = 3 ∧
      sixCluster.degree 4 = 3 ∧ sixCluster.degree 5 = 3 := by decide

/-- **The six-nucleon cluster has no saturated placement with budget three.** Nucleons `2` to `5`
have three bonds each, so a saturated placement uses all of them, and nucleon `0` then carries
four. -/
theorem sixCluster_not_saturated (H : SimpleGraph (Fin 6)) [DecidableRel H.Adj]
    (hp : IsPlacement sixCluster H 3) : ¬ IsSaturated sixCluster H 3 := by
  intro hs
  obtain ⟨_, h2, h3, h4, h5⟩ := sixCluster_degree
  have hadj : ∀ u : Fin 6, sixCluster.degree u = 3 → sixCluster.Adj u 0 → H.Adj 0 u :=
    fun u hu hA => (adj_of_degree_eq hp.1 (by rw [hs u, hu]; rfl) hA).symm
  have hsub : ({2, 3, 4, 5} : Finset (Fin 6)) ⊆ H.neighborFinset 0 := by
    intro u hu
    rw [SimpleGraph.mem_neighborFinset]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hu
    rcases hu with rfl | rfl | rfl | rfl
    · exact hadj 2 h2 (by decide)
    · exact hadj 3 h3 (by decide)
    · exact hadj 4 h4 (by decide)
    · exact hadj 5 h5 (by decide)
  have h4le := card_le_card hsub
  rw [SimpleGraph.card_neighborFinset_eq_degree] at h4le
  have := hp.2 0
  simp at h4le
  omega

/-! ## Unequal bond energies

Give bond `e` the energy `-c e` with `0 < m ≤ c e ≤ M`. -/

/-- The weight of a placement: the sum of its bond energies. -/
def weight {K : Type*} [AddCommMonoid K] (c : Sym2 V → K) (H : SimpleGraph V)
    [DecidableRel H.Adj] : K :=
  ∑ e ∈ H.edgeFinset, c e

/-- **P2 for nearly equal bond energies.** Let a saturated placement `H₀` have `N` bonds. If the
bond energies on `G` lie in `[m, M]` with `(N - 1)·M < N·m`, every placement of largest weight is
saturated. -/
theorem saturated_of_maximal_weight {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {c : Sym2 V → K} {m M : K} {G H H₀ : SimpleGraph V} [DecidableRel G.Adj] [DecidableRel H.Adj]
    [DecidableRel H₀.Adj] {b : ℕ} (hp : IsPlacement G H b) (hp₀ : IsPlacement G H₀ b)
    (hs₀ : IsSaturated G H₀ b) (hm : ∀ e ∈ G.edgeFinset, m ≤ c e)
    (hM : ∀ e ∈ G.edgeFinset, c e ≤ M) (hM0 : 0 ≤ M)
    (hgap : ((#H₀.edgeFinset : K) - 1) * M < (#H₀.edgeFinset : K) * m)
    (hmax : weight c H₀ ≤ weight c H) : IsSaturated G H b := by
  by_contra hns
  have hle : ∀ v ∈ (univ : Finset V), H.degree v ≤ min b (G.degree v) :=
    fun v _ => degree_le_min hp v
  have hlt : ∑ v, H.degree v < ∑ v, min b (G.degree v) := by
    refine lt_of_le_of_ne (sum_le_sum hle) fun heq => hns fun v => ?_
    exact (sum_eq_sum_iff_of_le hle).1 heq v (mem_univ v)
  rw [SimpleGraph.sum_degrees_eq_twice_card_edges, ← two_mul_card_of_saturated hs₀] at hlt
  have hcard : #H.edgeFinset + 1 ≤ #H₀.edgeFinset := by omega
  have hsubG : ∀ {F : SimpleGraph V} [DecidableRel F.Adj], F ≤ G → F.edgeFinset ⊆ G.edgeFinset :=
    fun hF => by
      intro e he
      rw [SimpleGraph.mem_edgeFinset] at he ⊢
      exact SimpleGraph.edgeSet_mono hF he
  have hup : weight c H ≤ (#H.edgeFinset : K) * M := by
    unfold weight
    rw [← nsmul_eq_mul, ← sum_const]
    exact sum_le_sum fun e he => hM e (hsubG hp.1 he)
  have hlow : (#H₀.edgeFinset : K) * m ≤ weight c H₀ := by
    unfold weight
    rw [← nsmul_eq_mul, ← sum_const]
    exact sum_le_sum fun e he => hm e (hsubG hp₀.1 he)
  have hcardK : (#H.edgeFinset : K) ≤ (#H₀.edgeFinset : K) - 1 := by
    rw [le_sub_iff_add_le]; exact_mod_cast hcard
  have : (#H.edgeFinset : K) * M ≤ ((#H₀.edgeFinset : K) - 1) * M :=
    mul_le_mul_of_nonneg_right hcardK hM0
  linarith

/-- **The port budget on a network** (`prop:port-cap-network-saturation`), in one statement:
(1) at equal bond energies, if a saturated placement exists, every placement with the most bonds
is saturated; (2) if `Σ_v min(b, deg_G v)` is odd, no placement is saturated; (3) the six-nucleon
production cluster has no saturated placement with budget three; (4) with bond energies in
`[m, M]`, `0 ≤ M`, and a saturated placement `H₀`, `(|E(H₀)| - 1)·M < |E(H₀)|·m` makes every
placement of weight at least that of `H₀` saturated. -/
theorem port_cap_network_package {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] :
    (∀ (G H H₀ : SimpleGraph V) [DecidableRel G.Adj] [DecidableRel H.Adj] [DecidableRel H₀.Adj]
        (b : ℕ), IsPlacement G H b → IsPlacement G H₀ b → IsSaturated G H₀ b →
        #H₀.edgeFinset ≤ #H.edgeFinset → IsSaturated G H b) ∧
    (∀ (G H : SimpleGraph V) [DecidableRel G.Adj] [DecidableRel H.Adj] (b : ℕ),
        Odd (∑ v, min b (G.degree v)) → ¬ IsSaturated G H b) ∧
    (∀ (H : SimpleGraph (Fin 6)) [DecidableRel H.Adj],
        IsPlacement sixCluster H 3 → ¬ IsSaturated sixCluster H 3) ∧
    (∀ (c : Sym2 V → K) (m M : K) (G H H₀ : SimpleGraph V) [DecidableRel G.Adj]
        [DecidableRel H.Adj] [DecidableRel H₀.Adj] (b : ℕ),
        IsPlacement G H b → IsPlacement G H₀ b → IsSaturated G H₀ b →
        (∀ e ∈ G.edgeFinset, m ≤ c e) → (∀ e ∈ G.edgeFinset, c e ≤ M) → 0 ≤ M →
        ((#H₀.edgeFinset : K) - 1) * M < (#H₀.edgeFinset : K) * m →
        weight c H₀ ≤ weight c H → IsSaturated G H b) :=
  ⟨fun _ _ _ _ _ _ _ hp hp₀ hs₀ hmax => saturated_of_maximal hp hp₀ hs₀ hmax,
   fun _ _ _ _ _ hodd => not_saturated_of_odd hodd,
   fun H _ hp => sixCluster_not_saturated H hp,
   fun _ _ _ _ _ _ _ _ _ _ hp hp₀ hs₀ hm hM hM0 hgap hmax =>
     saturated_of_maximal_weight hp hp₀ hs₀ hm hM hM0 hgap hmax⟩

end QOU.Nuclear.PortCapNetworkSaturation
