---
# qou-elvb
$schema: bean/1.0.0
title: "One Lean theorem stating every item: eleven pages (channel weights, live blocks, period weights, q-integer growth, Reeb symbol, Bring strands)"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T02:45:00Z
updated_at: 2026-12-28T02:45:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Pages colour-weighted-channel-collapse, live-blocks-audible, period-weight-grading, quantum-integer-growth-bounds, bound-state-needs-negative-weight, reeb-lattice-symbol, markov-trace-keeps-both-channels, bring-conjugation-on-gm, bring-twist-flips-hypercharge, strands-are-bring-elliptic-quotients, heisenberg-commutator-prop.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 898a7c906a, on two clauses); owner card; merged, PR #21154.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 898a7c906a. Signed on two clauses. The eleven theorems were compared with their pages item by item, down to the definitions. They compile from source, and so do the files that import a changed file (`QOU.lean` itself was not built); axioms at most propext, Classical.choice, Quot.sound. The Lean for both clauses is in `second-readings/live-blocks-and-markov-idempotents.lean` in the project files, compiled against this head with the same axioms.

**Clause 1: `live_blocks_audible`, item 5.** The page asks only that x is inaudible and μ is live. The theorem has item 5 under the non-degeneracy hypothesis of item 3. That hypothesis is not needed: t(x e_μ) = y_μ χ_μ(x), so χ_μ(x) = 0 when μ is live (`live_character_mod_inaudible`). Please state item 5 without it. The last sentence of the written proof, "Item 5 is item 3 again", also uses non-degeneracy. Proposed: "For item 5, take z = 1 in the computation of item 3: it gives χ_μ(x) = 0 for a live μ, with no condition on the character form."

**Clause 2: `markov_trace_keeps_both_channels`.** The page speaks of a trace on H₂(q) and of the two idempotents. The theorem speaks of `trSign` and `trSym`, which are defined as numbers; that they are the values of a trace on p₋ and p₊ is only in a comment. Please add `trace_on_idempotents` (every linear φ with φ(1) = 1 and φ(σ) = z takes these values on p₋ and p₊) and `channel_idempotents` (p₋ and p₊ are complementary orthogonal idempotents with σp₋ = −q⁻¹p₋ and σp₊ = qp₊) to the theorem.

The other changed hypotheses are right:
- Live blocks, R nonzero: over the zero ring every weight is 0 and also a non-zero-divisor, so item 4 fails there. The hypothesis is on item 4 only.
- q-integer growth: x + x⁻¹ − 2 = (x − 1)²x⁻¹ holds for a positive unit of an ordered commutative ring, and no other step divides. The changed proof text agrees.
- Bring twist: item 3 uses only that −r = r gives r = 0. Items 1 and 2 hold over every commutative ring.

## Both clauses applied, 2026-12-28

Head d3bdf0aa8c. Item 5 of `live_blocks_audible` no longer assumes non-degeneracy (`live_character_mod_radical` lost the hypothesis), and the written proof uses the proposed argument. `markov_trace_keeps_both_channels` now begins with `channel_idempotents` and `trace_on_idempotents`. Both compile with the same axioms.

**Clauses settled, read at d3bdf0aa8c.** Item 5 of `live_blocks_audible` holds for every live block without the condition on the character form, and the new sentence in the written proof is right: with z = 1 the computation of item 3 gives y_μ χ_μ(x) = 0, and a live weight is not a zero divisor. `markov_trace_keeps_both_channels` states the idempotents, their eigenvalues and the values of the trace on them. Both files and the importer TwistBlockConstraints compile; axioms propext, Classical.choice, Quot.sound.
