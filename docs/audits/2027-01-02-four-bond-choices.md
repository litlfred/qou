# Projector trace, both ends, Markov power, half-twist: what follows from the closed tetrahedron (2027-01-02)

Lean: [`QOU/Nuclear/BondChoicesClosedReading.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/BondChoicesClosedReading.lean)
and [`BraidKnotOctonion/CupCapTrace.lean`](../../folio/quantum-observable-universe/lean/BraidKnotOctonion/CupCapTrace.lean)
(no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`). It continues
[the note on four bond choices](2027-01-01-bond-choices-cut.md). No page, table label or number changes. No measured
value enters a proof, and no rule is preferred by its miss.

**The reference reading.** One bond in a group of 2(m + 1) strands closed to the vacuum has the share s with
2(2m + 1) s = m + 2, for every q. For the four strands of a tetrahedron, s = 1/2. That a nuclear bond is read this
way is itself a choice.

| Choice | Against the closed reading | Smaller premise | Status |
|---|---|---|---|
| Projector trace, s = 1/[2]² | Contradicts it for every q and every size of group: s ≤ 1/4, and a closed share is more than 1/4 | A strand closed on its own (the Markov step) fixes the number. Without that step the number is free | A choice |
| Both ends, u = s_a + s_b | Follows on a bulk bond whose two nucleons have a full port budget. Contradicts it with the projector trace at the ends, unless q² = 1 | Energy is counted once for each occupied port | Follows in the bulk from the closed reading and a full budget; a choice elsewhere |
| Uncapped Markov power | Contradicts it: no q gives 1/2 both on one tetrahedron and in the bulk | One factor z for each triangle, counted once | A choice |
| Half-twist share | Contradicts it for q ≠ 1, on one tetrahedron and in the bulk. At q = 1 it agrees on every edge | The two end values and one positive factor for each cell. The half-twist then follows | A choice, with one number less |

## 1. The projector trace

`projector_ne_closed`: if (q² + 1)² s = q² and t is the closed share of any group, then s < t. The closed shares fall
towards 1/4 from above, and the projector share reaches 1/4 only at q² = 1, so the two never meet.

Both readings take the probability of the same channel. They differ in the state. The closed reading conditions on the
whole group being in the vacuum. The Markov trace closes each strand on its own. Symmetry does not choose: on two open
strands the symmetric endomorphisms are spanned by the identity and the projector, and for each number s there is
exactly one normalised functional with the value s on the projector (`channel_probability_free`). The Markov step fixes
s = 1/[2]² (`projector_of_markov`).

## 2. Both ends

`both_ends_sum_iff`: the rule u = s_a + s_b on every bond is the same as saying that the total over bonds, with any
weights, is the total over occupied ports. So the smaller premise is "one unit of energy for each occupied port".

The port budget alone does not give the factor two. With 12 s = 3, a bond energy c·s meets the same budget for every c
(`budget_allows_any_factor`).

With the closed reading it does follow in the bulk. If u = 1/2 and both nucleons keep 12 s ≤ 3, then
s_a + s_b ≤ u (`closed_ge_both_ends`), with equality exactly when both budgets are full (`both_ends_of_saturated`).
The occupancy there is 1/4 for every q. The projector trace has that occupancy only at q² = 1
(`both_ends_projector_iff`).

So the projector trace and both ends are not one choice. The accuracy tables have a row that uses the first without
the second, and the closed reading with a full budget gives the second and excludes the first for q² ≠ 1.

## 3. The uncapped Markov power

`EdgeShareRulesClosedQuartet` already excludes it on one tetrahedron for q ≥ 1. New here is a statement for every q.
One tetrahedron has four triangles on six edges, so 1/2 needs 8z² = 1. In the face-centred cubic bulk every edge lies
in four triangles (`fcc_edge_in_four_triangles`), which is four triangles for every three edges, so 1/2 needs 8z⁴ = 1.
Both together are impossible (`uncapped_not_both`).

The exponent n_t/n_e is not the number of triangles at an edge. If each edge carried z to that number, the product
over the edges would be z^(3 n_t), because a triangle has three edges (`product_of_local_powers`). The rule has the
product z^(n_t). So it gives each triangle one factor, shared among its edges, and the page's words "the number of
completed cells per edge" mean this ratio.

## 4. The half-twist share

With q = h² the share on an edge with k cells satisfies s_k (h⁴ + 1) = h^(6 − k).

* In the bulk, k = 4, it is 1/2 only at q = 1 (`halfTwist_bulk_iff`). The same holds for k = 1, the edge of a single
  tetrahedron (`halfTwist_one_cell_iff`).
* For k = 3 there is one more value, h³ = h² + h + 1 (`halfTwist_three_cells_iff`). It does not rescue the rule,
  because the other edges fail there.
* s₄ = 1/[2] is the trace of the cup–cap on an open pair, which is the turnback share. s₀ = q³/(q² + 1) is the open
  share that the turnback rule uses. Given these two values and one positive factor c for each cell, c = q^(−1/2)
  (`halfTwist_factor_forced`). So the half-twist is not a separate number. What is chosen is the two ends and that the
  steps between them are equal.

The half-twist rule and the turnback rule still differ for k = 1, 2, 3, so they stay two choices.

## 5. What this does to the list of choices

The count does not drop: each of the four is still used by a row that the closed reading does not give. Two smaller
changes are possible, and both would need the owner:

* "Both ends" could be stated as derived for bulk bonds with a full budget, if its rows used the closed share 1/2 in
  place of the projector trace. That changes numbers.
* The half-twist rule could be stated with the two turnback values and equal steps. That changes no number.

## 6. Literature

The Markov trace and its value on the projector are standard: Jones, Invent. Math. 72 (1983) 1. The Catalan ranks are
those of Temperley and Lieb, Proc. R. Soc. A 322 (1971) 251. One web search on 2027-01-02 found no earlier comparison
of the two as nuclear bond shares. Nothing is claimed as new mathematics.
