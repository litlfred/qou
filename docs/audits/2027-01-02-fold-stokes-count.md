# Counting a fold: ordered Stokes on two joined tetrahedra

Owner, verbatim, relayed by swarm manager #2 (2027-01-02):
- *"9 from the tertrahedera symmetries that we need to rotate through?"*
- *"during a folding computaiton for example / non-abelan stokes computaiton"*
- *"or the 9 is the wick/reeb loop count for empty knot to traverse tetrahedra and do nothing"*
- *"[ ] from association of non-abelan sotkes to volume conjecutre?"*
- *"this is cap and cup applied to vaccum loop/empty loop?"*
- *"need non-abeliabn stokes written with [ ] ?"*

Earlier notes: `docs/audits/2027-01-02-ten-edges-of-two-joined-tetrahedra.md` and `docs/audits/2027-01-02-the-dual-of-the-photon-trace.md` §7. There [9] and [10] did not follow, among other reasons because numbering the edges is a choice.

## 1. Setting and rules, fixed before any count

**S1. The body.** Two tetrahedra joined along a triangle: 5 corners (3 on the rim, 2 tips), 9 edges, 6 outer faces, a closed surface (a sphere). After the 2-3 move: three tetrahedra around the new edge that joins the tips; 10 edges; the outer surface is the same.

**S2. The book's fold and its Stokes law.** The only forms used are those on the pages:
- `thm:shaped-tetrahedra-qsc-and-nonabelian-stokes` item 1, with its complement remark: edge transports g_ij in any group, facet holonomies f_ijk, and the law f₀₁₂ f₀₂₃ = f₁₂₃⁽⁰⁾ f₀₁₃;
- `prop:qtetrahedron-hinge-fold-stokes`: fold one facet across a hinge, with four face holonomies;
- `prop:kron-apex-fold-stokes`: remove the apex, leaving three kites whose product is the conjugated base loop;
- `prop:quantum-six-j-identities`: colours, loop weight (−1)^x [x+1], faces with a + b + c even and the triangle inequalities, and the 2-3 move as the pentagon identity.
No other holonomy is assumed. In particular, nothing puts a crossing σ on an edge unless a page does.

**S3. Reading off "stacked crossings".** The telescoped Stokes form σⁿ − σ⁻ⁿ = h·Σ_k σ^{n−1−2k} needs n crossings **of one pair of strands, in one order**. To read off n, the ordered Stokes product of the fold is written out, and it is checked whether its letters are crossings of one pair. If they are transports of different pairs of corners, or if they cancel, that is the answer, and no n is assigned.

**S4. Gauge.** Transports along a spanning tree of the 5 corners (4 edges) can be set to 1 by a change of frame at the corners. Only the number of independent loops after gauge counts as content: 9 − 4 = 5 before the move and 10 − 4 = 6 after it.

**S5. Walks.** A walk that uses each edge once (an Euler trail) is counted on the 1-skeleton, for two simplices joined along e corners, for general e. Its holonomy is computed for a flat connection. No cost per step is assumed unless a page gives one.

**S6. Letters or states.** Whether a step corresponds to a letter or to a state is decided from `prop:quantum-six-j-identities` (colour x = x strands, x + 1 states, loop [x + 1]). It is decided before the count, not by the result.

**S7. No rule is sought that returns 9 and 10.** If the fold gives another n, if the letters are not stacked on one pair, if the result depends on the net, or if only 5 and 6 survive gauge, that is the answer. No measured value; no comparison with 137. Note, script and Lean only; no page text.

## 2. Answer

**The fold does not stack crossings on one pair of strands, so no n can be read off.** The book's folds multiply transports along edges that join *different* pairs of corners. If one puts crossings of a single pair on all edges anyway (no page does), they commute. On the closed surface each edge then enters once in each direction, so the exponents cancel: **n = 0, for every net, before and after the move.** What survives gauge is 5 independent loops before the move and 6 after it. A net's boundary word has 8 letters. Euler walks exist as the manager counted. Lean proves where a walk must start and end for every odd e, and that none exists after the move for even e > 0; existence is proved only at e = 3. But no page gives a step a cost, a step is neither a letter nor a state of any bundle, and no page has the two-loop vacuum diagram. **No rule on the pages returns 9 and 10.**

Checks: `docs/audits/scripts/fold_stokes_count_check.py` (integers and sympy, exact, 50/50). Lean: `QOU/BraidsAndKnots/FoldStokesCount.lean`, 16 theorems, no `sorry`, no warnings, axioms at most `propext`, `Classical.choice`, `Quot.sound`.

## 3. The telescoped Stokes form

In any ring, for a unit s with inverse s′ and s − s′ = h central (`telescope_stokes`):

> sⁿ − s′ⁿ = h · Σ_{i<n} sⁱ s′^{n−1−i}.

This is Mathlib's `Commute.geom_sum₂_mul`. The scalar case is already in the corpus as `QOU.MTower.StrandBindingCost.sub_mul_qIntSym`.
- On the eigenvalue q of a crossing the sum is h[n] (`symmetric_telescope`).
- On −q⁻¹, n + 1 crossings give (−1)ⁿ h[n + 1] (`antisymmetric_telescope`). So, for the crossing without its scale r (eigenvalues q and −q⁻¹), it is a scalar h[n] for n odd and ± h[n] by state for n even, as the manager found. A strand of the model crosses itself by r·g, and r·g minus its inverse is then in general not a number.
- Consecutive terms differ by s², that is by q² on an eigenstate. This is where a spacing q² comes from: from n crossings **of one pair of strands, stacked in one order**.

## 4. Writing the book's fold in this form (S2, S3)

- *Tetrahedron, Stokes law* (`thm:shaped-tetrahedra-qsc-and-nonabelian-stokes` item 1). It reads f₀₁₂ f₀₂₃ = f₁₂₃⁽⁰⁾ f₀₁₃. Each facet holonomy is three transports g_ij on three edges with three different pairs of corners. The transports lie in an arbitrary group G, and no page identifies them with a crossing σ of one pair of strands.
- *Hinge fold* (`prop:qtetrahedron-hinge-fold-stokes`): four face holonomies H₁ = K_{R} H₂ K_L⁻¹, each again a product of three transports on three different edges.
- *Apex fold* (`prop:kron-apex-fold-stokes`). Its ordered product K₁₂K₂₃K₃₁ has 3 kites × 3 letters = 9 letters. Of the 6 spoke letters, 4 cancel in pairs (g₂⁻¹g₂ and g₃⁻¹g₃); g₁ and g₁⁻¹ remain as a conjugation. So: 4 cancel, 2 remain as a conjugation, 3 base letters.
  - This 9 is a count of letters before cancellation. The spokes are gauge: they form a spanning tree of the apex.
  - It belongs to one tetrahedron and its apex, not to the two joined tetrahedra.

So the letters are **not** crossings of one pair of strands, and the telescoped form does not apply (S3). No n is assigned.

*If one places crossings of one pair on every edge anyway* (a choice no page makes): powers of one element commute, so the ordered product is σ to the sum of the exponents (`zpow_prod`).
- On the closed surface of the two tetrahedra each of the 9 edges lies on two faces and enters once in each direction. An edge passed backwards gives the inverse crossing: this is the page's rule U_ji = U_ij⁻¹, carried over to the choice. So each exponent sum is 0 (script). The product is 1 and **n = 0** (`zpow_prod_of_sum_zero`).
- This holds for each of the **75 nets**, the spanning trees of the dual graph.
- The 2-3 move adds only an inner edge and leaves the outer surface unchanged, so n = 0 after it too.

## 5. The four questions of the folding test

**(a) The ordered Stokes product on the closed surface.** A net of the 6 outer faces has 5 folds and 4 cut edges in every one of the 75 nets, and its boundary word has 2 · 4 = 8 letters, each cut edge twice. For edge transports the closed product is 1, whatever the curvature: item 1 of the page holds "for any edge parallel transports". The defect Ω appears only if faces carry values of their own ("arbitrary v₀-basepointed surface holonomies"). After gauge (S4) there are 5 independent loops before the move and 6 after it.

**(b) Which edges contribute; the cost of a fold.** After gauge the 5 (or 6) edges off a spanning tree contribute, and which ones they are depends on the tree chosen. The only fold cost on a page is the hinge cost of `prop:qtetrahedron-hinge-fold-stokes`: ΔE = ½(‖I − K_L‖² + ‖I − K_R‖²) ≥ ¼‖I − H₁H₂ᵀ‖², which is 128 h²/[2]⁴ for its Cayley connection. That cost is not a power q² per step. The twisted Dirac square and fourth power on main (`docs/audits/2027-01-02-d4-weight-from-the-two-three-move.md`) change by 24 and by 144 + 36(2 − 2 cos φ) under the move, not by a factor q² per edge.

**(c) Successive weights q², a round of three giving q³.** On the pages read, weights differing by q² arise only from stacked crossings of one pair (§3) or from the loop of one strand (§7). The fold gives neither. No page gives a round of three the factor q³.

**(d) Independence of the net.** The count 8 and the closed product 1 (for edge transports, whatever the curvature) do not depend on the net. The ordered product itself changes with the net and the base point only by conjugation. So the net is no source of a number. What survives is 5 and 6 (S7).

## 6. Walks that use each edge once

Two simplices joined along e rim corners: the tips have degree e and the rim corners e + 1 (`degree_tip`, `degree_rim`). After the move every corner has degree e + 1 (`degree_after_move`). With Mathlib's `IsEulerian.even_degree_iff`:
- for e odd, every Euler walk runs from one tip to the other (`euler_tip_to_tip`), and after the move it is closed (`euler_closed_after_move`);
- for e even and positive there is none after the move (`no_euler_after_move_even`). Before the move, for e = 2, the two odd corners are the rim corners, so the walk runs rim to rim and not tip to tip;
- for e = 3 both walks exist: explicit walks, checked by `decide` (`tipWalk_eulerian`, `closedWalk_eulerian`). The script counts 132 Euler walks from one tip, all ending at the other, and 528 closed directed ones from one corner of the complete graph on five corners.
- Existence for general odd e is not proved in Lean.

Tests of the owner's "walk that does nothing":
- **(a) Flat connection.** For a pure-gauge connection, U_vw = g_v g_w⁻¹, the holonomy of a path is g(first)·g(last)⁻¹, and a closed path gives 1 (`gauge_holonomy`, `gauge_holonomy_closed`). A flat connection on the 3-ball after the move is pure gauge, so the closed walk has holonomy 1. The open walk from tip to tip gives g(tip)·g(tip′)⁻¹, which is not gauge invariant.
- **(b) A cost per step.** No page gives a step of a walk a cost, q² or any other. Searched with `corpus_search` for "Eulerian walk", "Euler trail", "Reeb loop", "Wick loop": no hits. The text hits for "Eulerian" are the Eulerian velocity of a fluid. With a cost q² per step put in by hand, a sum over the place of one event along n steps is [n] up to a power of q. That is the definition of [n], so it counts steps and adds nothing.
- **(c) Dependence on the walk.** With such a cost the sum depends only on the length, not on which of the 132 (or 528) walks is taken. Without a cost there is nothing to compare.
- **(d) One event on the open walk and one on the closed.** No page has such a process, so the product [9][10] has no source, and neither has a further q.

## 7. Cap and cup, the loop [N], colours 8 and 9

- *The loop.* On a strand with N states, cap after cup is [N] = q^{N−1} + … + q^{−(N−1)}, with neighbouring terms differing by q². In `prop:quantum-six-j-identities` an edge of colour x carries (−1)^x [x + 1].
- *Letters or states* (S6, decided from that page before the count). Colour x is x strands with x + 1 states and loop [x + 1]. So if a step of a walk were a letter, 9 and 10 steps would give [10] and [11]; if it were a state, [9] and [10] would need 8 and 9 letters. The steps of the walk are edges of the body. No page makes them the letters or the states of one bundle, so neither reading is given.
- *Colours 8 and 9 together.* On one face (a + b + c even, triangle inequalities) they need an odd third colour, 1 to 17 (script). Their loop weights are +[9] and −[10], so the signs differ. In the state sum every colour is summed with weight (−1)^x [x + 1]. A fixed pair of colours needs a reason, and no page gives one.
- *A closed vacuum diagram with two such loops on the two tetrahedra:* no page has it. Searched "vacuum loop" (the hits are `rem:q-chiral-root-of-vacuum-loop` and the vacuum ring, one loop value d = q + q⁻¹), "cup and cap", "bipyramid": the bipyramid pages are `prop:bipyramid-pachner-stiffening` (conductance) and the shaped-tetrahedra complement remark (Kashaev–Luo–Vartanov flatness).
- *The factor q from framing.* On the n-th Jones–Wenzl idempotent the ribbon twist is (−1)ⁿ A^{n(n+2)} (`per-strand-framing-datum-properties`, citing Habiro). That is not one power of q per loop.
- *The volume conjecture.* The 2-3 move is the pentagon identity (`quantum-six-j-identities` item 1), so the body's value does not change under it. A normalising loop that is divided out carries no coupling unless something not invariant under the move picks it. As in the earlier note, nothing on the pages does.

## 8. Summary

| Question | Answer |
|---|---|
| stacked crossings in the book's fold | none: transports of different pairs of corners |
| crossings of one pair placed on all edges (choice) | commute; every edge once each way; n = 0 for all 75 nets, before and after the move |
| letters of a net's boundary word | 8 (4 cut edges twice), every net |
| independent loops after gauge | 5 before, 6 after the move |
| apex fold of one tetrahedron | 9 letters: 4 spoke letters cancel, 2 remain as a conjugation, 3 base letters |
| fold cost on a page | hinge cost 128 h²/[2]⁴; not q² per step |
| weights q² apart | on the pages read, only from stacked crossings of one pair, or the loop of one strand |
| Euler walks | where they start and end, for every odd e, and none after the move for even e > 0 (Lean); existence at e = 3 (Lean); 132 and 528 at e = 3 |
| flat closed walk | holonomy 1 (Lean) |
| cost per step, event product, further q | on no page |
| colours 8 and 9 | allowed on a face with an odd third colour; signs differ; summed in the state sum; no reason to fix them |

## 9. Files

- `docs/audits/scripts/fold_stokes_count_check.py`: exact, 50/50.
- `folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/FoldStokesCount.lean`: 16 theorems.
