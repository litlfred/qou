import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Strands as conductors: swaps against a one-way loop (bean qou-6ldx)

Nucleons are the vertices of an electrical network and each strand between two nucleons is a conductor `c`. A loop of
strands through `ℓ` nucleons puts one conductor on each of the `ℓ` edges of a cycle `Z` and costs `ℓ - 1` crossings. The
`ℓ - 1` swaps along all edges of `Z` but one cost the same and put two conductors on each. Everything else in the
network, `b`, is arbitrary.

* `swaps_ge_loop`: a sum of products of conductances over edge sets that never contain all of `Z` is, on the average over
  the edge left out, at least as large for the swaps.
* `exists_swaps_ge_loop`: so for some choice of that edge the swaps do at least as well.
* `tree_swaps_ge_loop`: the case of spanning trees, which is Kirchhoff's cofactor by the matrix-tree theorem. Forests
  rooted at a ground are the same case, with the ground as one more vertex.
* `tree_swaps_energy_le`: the same for an energy `-κ L`, with `L` nondecreasing, for example a logarithm.
* `average_rerouted`, `average_rerouted_le`: the energies of the currents `i` of the loop, when the current of one edge is
  sent back round the loop and the other edges have half the resistance. Their average is at most `∑ i²`.

The conductances are nonnegative and nothing else is used about them. No measured value is used.
-/

namespace QOU.Nuclear.NetworkPrefersSwaps

open Finset

variable {E R : Type*} [DecidableEq E] [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The network `b` with `c` more on each edge of `Z`. -/
def more (b : E → R) (Z : Finset E) (c : R) : E → R := fun e => (if e ∈ Z then c else 0) + b e

/-- The sum over the edge sets of `F` of the products of conductances. -/
def poly (F : Finset (Finset E)) (w : E → R) : R := ∑ T ∈ F, ∏ e ∈ T, w e

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem prod_more (b : E → R) (Z T : Finset E) (c : R) :
    ∏ e ∈ T, more b Z c e = ∑ A ∈ T.powerset, (if A ⊆ Z then c ^ A.card else 0) * ∏ e ∈ T \ A, b e := by
  unfold more
  rw [prod_add]
  refine sum_congr rfl fun A _ => ?_
  congr 1
  split_ifs with h
  · rw [prod_congr rfl fun e he => ite_eq_left (h he), prod_const]
  · obtain ⟨e, he, hn⟩ := not_subset.mp h
    exact prod_eq_zero he (ite_eq_right hn)

/-- `n ≤ (n - k) 2^k` for `k < n`. -/
theorem count_le : ∀ k m : ℕ, k + (m + 1) ≤ (m + 1) * 2 ^ k := by
  intro k m
  induction k with
  | zero => simp
  | succ k ih =>
    have : 1 ≤ 2 ^ k := Nat.one_le_two_pow
    have h2 : (m + 1) * 2 ^ (k + 1) = (m + 1) * 2 ^ k + (m + 1) * 2 ^ k := by ring
    have h3 : 1 ≤ (m + 1) * 2 ^ k := Nat.mul_pos (Nat.succ_pos m) this
    omega

theorem term_le {c : R} (hc : 0 ≤ c) {Z A : Finset E} (hA : ¬ Z ⊆ A) :
    (Z.card : R) * (if A ⊆ Z then c ^ A.card else 0) ≤
      ∑ e ∈ Z, if A ⊆ Z.erase e then (2 * c) ^ A.card else 0 := by
  by_cases h : A ⊆ Z
  · rw [ite_eq_left h, ← sum_filter, sum_const, nsmul_eq_mul]
    have hf : (Z.filter fun e => A ⊆ Z.erase e) = Z \ A := by
      ext e
      simp only [mem_filter, mem_sdiff]
      refine and_congr_right fun _ => ⟨fun hs he => notMem_erase e Z (hs he), fun he x hx => ?_⟩
      exact mem_erase.mpr ⟨fun hxe => he (hxe ▸ hx), h hx⟩
    have hlt : A.card < Z.card := card_lt_card ⟨h, hA⟩
    obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_lt hlt
    have hd : (Z \ A).card = m + 1 := by rw [card_sdiff_of_subset h]; omega
    have hn : (Z.card : R) ≤ ((m + 1 : ℕ) : R) * 2 ^ A.card := by
      have := count_le A.card m
      exact_mod_cast (show Z.card ≤ (m + 1) * 2 ^ A.card by omega)
    rw [hf, hd, mul_pow, ← mul_assoc]
    exact mul_le_mul_of_nonneg_right hn (pow_nonneg hc _)
  · rw [ite_eq_right h, mul_zero]
    refine sum_nonneg fun e _ => ?_
    split_ifs
    · exact pow_nonneg (by positivity) _
    · exact le_rfl

/-- **On the average over the edge left out, swaps do at least as well as the loop.** -/
theorem swaps_ge_loop (F : Finset (Finset E)) {b : E → R} (hb : ∀ e, 0 ≤ b e) {c : R} (hc : 0 ≤ c) {Z : Finset E}
    (hF : ∀ T ∈ F, ¬ Z ⊆ T) :
    (Z.card : R) * poly F (more b Z c) ≤ ∑ e ∈ Z, poly F (more b (Z.erase e) (2 * c)) := by
  unfold poly
  rw [sum_comm, mul_sum]
  refine sum_le_sum fun T hT => ?_
  simp only [prod_more]
  rw [sum_comm, mul_sum]
  refine sum_le_sum fun A hA => ?_
  rw [← mul_assoc, ← sum_mul]
  exact mul_le_mul_of_nonneg_right
    (term_le hc fun h => hF T hT (h.trans (mem_powerset.mp hA))) (prod_nonneg fun e _ => hb e)

/-- **For some edge left out, swaps do at least as well as the loop, at the same number of crossings.** -/
theorem exists_swaps_ge_loop (F : Finset (Finset E)) {b : E → R} (hb : ∀ e, 0 ≤ b e) {c : R} (hc : 0 ≤ c)
    {Z : Finset E} (hZ : Z.Nonempty) (hF : ∀ T ∈ F, ¬ Z ⊆ T) :
    ∃ e ∈ Z, poly F (more b Z c) ≤ poly F (more b (Z.erase e) (2 * c)) := by
  refine exists_le_of_sum_le hZ ?_
  rw [sum_const, nsmul_eq_mul]
  exact swaps_ge_loop F hb hc hF

section Currents

omit [DecidableEq E] [LinearOrder R] [IsStrictOrderedRing R] in
/-- Twice the energies after rerouting, summed over the edge that is left out. -/
theorem average_rerouted (Z : Finset E) (i : E → R) :
    ∑ e ∈ Z, ∑ f ∈ Z, (i f - i e) ^ 2 = 2 * (Z.card * ∑ f ∈ Z, i f ^ 2 - (∑ f ∈ Z, i f) ^ 2) := by
  have h : ∀ e f, (i f - i e) ^ 2 = i f ^ 2 + i e ^ 2 - 2 * (i e * i f) := fun e f => by ring
  simp only [h, sum_add_distrib, sum_sub_distrib, sum_const, nsmul_eq_mul, ← mul_sum, ← sum_mul]
  ring

omit [DecidableEq E] in
/-- **On the average, rerouting the current of one edge through the others at half the resistance costs no energy.** -/
theorem average_rerouted_le (Z : Finset E) (i : E → R) :
    ∑ e ∈ Z, ∑ f ∈ Z, (i f - i e) ^ 2 ≤ 2 * (Z.card * ∑ f ∈ Z, i f ^ 2) := by
  rw [average_rerouted]
  linarith [sq_nonneg (∑ f ∈ Z, i f)]

end Currents

section Trees

variable {V : Type*} [DecidableEq V]

omit [DecidableEq V] in
/-- No tree contains all edges of a cycle. -/
theorem not_cycle_subset_tree {G H : SimpleGraph V} {v : V} {p : G.Walk v v} (hp : p.IsCycle) (hH : H.IsAcyclic) :
    ¬ ∀ e ∈ p.edges, e ∈ H.edgeSet := fun h => hH _ (hp.transfer h)

/-- **Trees and forests.** Let a loop of strands run along a cycle of nucleons, and let `F` consist of edge sets of
graphs without cycles, for example of all spanning trees. Some choice of swaps along all edges of the cycle but one gives
a sum over `F` at least as large. -/
theorem tree_swaps_ge_loop {G : SimpleGraph V} {v : V} {p : G.Walk v v} (hp : p.IsCycle) (F : Finset (Finset (Sym2 V)))
    (hF : ∀ T ∈ F, ∃ H : SimpleGraph V, H.IsAcyclic ∧ (T : Set (Sym2 V)) = H.edgeSet) {b : Sym2 V → R}
    (hb : ∀ e, 0 ≤ b e) {c : R} (hc : 0 ≤ c) :
    ∃ e ∈ p.edges.toFinset, poly F (more b p.edges.toFinset c) ≤
      poly F (more b (p.edges.toFinset.erase e) (2 * c)) := by
  refine exists_swaps_ge_loop F hb hc ?_ fun T hT h => ?_
  · rw [List.toFinset_nonempty_iff]
    intro h
    have := hp.three_le_length
    rw [← SimpleGraph.Walk.length_edges, h] at this
    simp at this
  · obtain ⟨H, hH, he⟩ := hF T hT
    refine not_cycle_subset_tree hp hH fun e hx => ?_
    rw [← he]; exact_mod_cast h (List.mem_toFinset.mpr hx)

/-- **The network energy.** Let `L` be nondecreasing on the positive values, for example a logarithm, and let the energy
be `-κ L` of the sum over `F` with `κ ≥ 0`. If that sum is positive for the loop, some choice of swaps has no more
energy. -/
theorem tree_swaps_energy_le {G : SimpleGraph V} {v : V} {p : G.Walk v v} (hp : p.IsCycle) (F : Finset (Finset (Sym2 V)))
    (hF : ∀ T ∈ F, ∃ H : SimpleGraph V, H.IsAcyclic ∧ (T : Set (Sym2 V)) = H.edgeSet) {b : Sym2 V → R}
    (hb : ∀ e, 0 ≤ b e) {c : R} (hc : 0 ≤ c) {L : R → R} (hL : ∀ x y, 0 < x → x ≤ y → L x ≤ L y) {κ : R} (hκ : 0 ≤ κ)
    (hpos : 0 < poly F (more b p.edges.toFinset c)) :
    ∃ e ∈ p.edges.toFinset, -(κ * L (poly F (more b (p.edges.toFinset.erase e) (2 * c)))) ≤
      -(κ * L (poly F (more b p.edges.toFinset c))) := by
  obtain ⟨e, he, h⟩ := tree_swaps_ge_loop hp F hF hb hc
  exact ⟨e, he, neg_le_neg (mul_le_mul_of_nonneg_left (hL _ _ hpos h) hκ)⟩

end Trees

end QOU.Nuclear.NetworkPrefersSwaps
