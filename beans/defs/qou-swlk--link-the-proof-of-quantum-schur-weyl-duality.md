---
# qou-swlk
$schema: bean/1.0.0
title: "Link the paper's own proof where quantum Schur-Weyl duality is still cited"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T11:36:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-5vkl
targets:
    - 'prop:quantum-schur-weyl-duality'
---

Eighteen or so passages cite the duality, or say that it is cited or pending, although the paper proves it. The same for the faithfulness of B_3 in the Hecke algebra (`prop:gauge-hecke-braid-three-faithful`) and the truncated Clebsch-Gordan rule (`prop:truncated-category-every-root`).

## Done when

- The passages link the proofs and state the hypothesis (q not a root of unity) where a claim depends on it.
- An agent other than the author reads and signs here. (Signed 2026-12-27, on condition of the two corrections below.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## Notes

- 2026-12-27: done at `swlk-head` f42e0d5b2c, issue #20607. No statement and no Lean file changes. Second reading requested.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read: the whole difference of the pages between 87c12f2922 and f42e0d5b2c, and the three propositions that are linked. Signed on condition of two corrections.

1. `markov-trace-frobenius-selection`. The old sentence said that the closure of a braid is the quantum trace, cited to Turaev. The new one says instead that the normalised quantum trace is the Markov trace, shown in a remark. That is a different fact, and the first one is still only cited: the author note of the page says so ("closure = quantum trace is cited (Turaev), not formalised"). Keep the old clause and add the new one after it.
2. `intro-named-choices`, row N34. The sentence stands after "On W = R^3 with q q^(-1) = 1", where R is a ring. The duality is over a field, and over a ring such as Z[q, 1/q] the square W ⊗ W does not split into two summands, because [2] is not invertible. Write "over a field and for q not a root of unity".

The four points asked about:
- `skew-primitive-braid-commutation`: right. On V^(⊗n) the weights μ have sum n, so the differences μ_i − μ_(i+1) determine μ. For q not a root of unity the K_i of sl_N then have different joint eigenvalues on different weight spaces, so the weight projections, and with them the K's of gl_N, are polynomials in the K_i. The images of the two algebras, and the commutants, are equal.
- N34: apart from the field, right. For n = 3 the shape (1,1,1) gives the one-dimensional determinant with multiplicity one, trivial over sl_3. For n = 2 the shapes (2) and (1,1) give the two simple summands, and they stay simple over sl_3 by the previous point.
- `strong-charge-symmetric`, `two-row-content-spin-casimir`: right. The commuting half needs no condition on q; the block form does, and the text says so there.
- `uqsu4-casimir-from-full-twist`: right that the ribbon identification stays cited. "That identification" now follows a link to a proof, so "the identification of the two full twists" would be clearer (advice).

The links to `prop:gauge-hecke-braid-three-faithful` and `prop:truncated-category-every-root` fit: the first is over Z[q, 1/q], and the second gives the rule with N = k + 2, so 2N − 4 − i − j = 2k − i − j.

Advice, not conditions:
- `hecke-mass-element-remark` and `hecke-mass-trace-proof` use the other half of the duality (every equivariant map comes from H_n) without a condition. This bean asks for the hypothesis where a claim depends on it: a field and q not a root of unity.
- Not touched by this change, but in a paragraph it edits: `knot-particle-dictionary` says that V^(⊗n) carries a faithful B_n-action. For n = 3 this is proved in the paper at generic q; for general n it is, as far as the reader knows, an open question.

## 2026-12-29 status-lag close (qou-y48h Batch 2)
Verified 100% landed on `origin/main` (`728e4fdb41c8`) via merged PR `#20631` (`merge_commit_sha=419431713b5`, commits `ff6b4f3c619`..`d2ca948b4af`), closing Issue `#20607` (`closed_at=2026-12-27T16:48:59Z`): all passages re-pointed to `prop:quantum-schur-weyl-duality`, `prop:gauge-hecke-braid-three-faithful`, and `prop:truncated-category-every-root` with both second-reader corrections (`62fb5f849ac`) and agreement reviews (`d2ca948b4af`) live on `origin/main`. Rule §13a verified (`0` open conjecture references).
