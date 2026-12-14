# Preregistration: an instance of `BulkBondPortHalving` from the fewest-pairs rule

Written and committed before the probe script exists. Owner card 2026-12-14 17:14Z, thread "Work the open-problem attack strategies", verbatim option: *"α and β decay bulk term"* (option text: preregister a test of the bulk port-halving premise). Follows `docs/audits/2026-12-07-bulk-edge-share-derivation.md` (open item 2) and `docs/audits/2026-12-07-edge-share-integrality-nogo.md`. Exact arithmetic only. No AME, CODATA or q0 value enters, nothing is scored and nothing is wired.

**Disclosure.** Before this file was written, one exploratory structural scan (no data: degrees and tetrahedron counts only) ran on the production complexes for A = 4, 16, 40, 56, 120 and 208. It showed that "both endpoints have degree ≥ 6" and "t_e ≥ 2" disagree on many edges, for example 209 of 532 edges at A = 120. Prediction P4 below is written knowing that.

## Setting (corpus premises, unchanged)

Each node is a (3,3) web with 6 ports, 3 outgoing and 3 incoming. It is neutral when out ≡ in (mod 3) (`BondPortNeutrality.Neutral`). A bond carries one strand (one port at each end) or a conjugate pair (two ports, one each way). Saturation (P2): a node uses all 6 ports when it can.

## The rule under test

**Fewest pairs (FP).** Among the saturated neutral port assignments at a node, take one with the fewest conjugate pairs. A pair uses two ports and a single strand uses one, so FP is "use single strands wherever neutrality allows".

## Predictions

**L1 (node lemma, Lean).** At a node of degree d ≥ 3 with at most one strand or one pair per edge, a saturated neutral assignment needs at least max(0, 6 − d) pairs, and that minimum is reached. For d ≥ 6 it is reached by single strands alone, 3 out and 3 in.

**L2 (K₄, Lean).** K₄ (degree 3) has no saturated assignment with a single strand on any edge. FP therefore puts a pair on every K₄ edge, which gives p_K₄ = 2 and recovers P1 (`bond_uses_one_pair`). This extends `k4_no_single_strand_orientation`, which covers single strands only.

**L3 (FCC bulk, Lean).** On the FCC lattice (ℤ³, even coordinate sum, 12 nearest neighbours ±e_i ± e_j), orienting the 6 bonds along d₁ = (1,1,0), d₂ = (1,0,1) and d₃ = (0,1,1) out of every node gives every node 3 out and 3 in. That is neutral and saturated with single strands. So FP gives p_bulk = 1 = p_K₄/2, an instance of `BulkBondPortHalving`, and `half_share_of_port_halving` gives s = 1/2. The value is the classical count 6/12, which is the division by a count that the integrality no-go requires.

**L4 (named choice, recorded).** The orientation in L3 picks 3 of the 6 bond directions. Averaged over the 8 choices (one per sign pattern), every bond is used with probability 1/2, so the share is the same 1/2 on every bond. The choice does not move the share.

**P4 (finite complexes, exact, no data).** On the production complexes (`TetrahedralSimplicialEvaluator.complex_for_a`, A = 2 … 430), FP fixes the edge class only where both endpoints have d ≥ 6 (singles possible at both ends) or both have d = 3 (pairs forced). Predicted:
(a) FP's forced-pair edges are a strict subset of the t_e ≤ 1 edges, and FP's single-capable edges include more than the t_e ≥ 2 edges, so FP does **not** reproduce the one-cell rule's classes on finite complexes;
(b) at nodes with 3 < d < 6, FP needs 6 − d pairs but does not say on which edges, so a further choice would be needed there.

## Stop rule and reading

- If L1, L2 or L3 fails, FP is dropped and `BulkBondPortHalving` stays without an instance.
- If they hold, the result is scope (b): FP is an instance of `BulkBondPortHalving` in the saturated bulk, and it derives s = 1/2 there from the neutrality and saturation premises plus the FP choice.
- If P4(a) holds, the conjecture `conj:one-cell-edge-share-rule` is **not** derived as stated. Its bulk value is derived, but its t_e classification is not. Nothing is rescored against AME, because FP leaves the boundary underdetermined (P4(b)). Scoring a completed boundary rule would need its own preregistration and an owner card.
