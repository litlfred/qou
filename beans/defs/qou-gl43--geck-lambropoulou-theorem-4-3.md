---
# qou-gl43
$schema: bean/1.0.0
title: 'Geck-Lambropoulou math/0405508 Theorem 4.3: all Markov traces on the Hecke algebras of type B'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T05:55:00Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`arxiv-math-0405508v1#theorem:4.3`. For each z and each sequence y_1, y_2, ... there is exactly one Markov trace on the
union of the Iwahori-Hecke algebras of type B with parameter z and these values at t_0' t_1' ... t_{k-1}'.

Proved over any commutative ring, with the two quadratic parameters a, c, d arbitrary and b invertible. The source has a
commutative ring too, and uses the theorem of Geck and Pfeiffer on trace functions for existence. No scored value uses the theorem.

## Done when

- [x] Existence, for every z and every sequence, over a commutative ring
- [x] Uniqueness
- [x] No sorry, standard axioms only, ratchets clean, merged

## Progress 2026-12-24

Proved in full: `TypeBMarkov.geck_lambropoulou_theorem_4_3`. PR #18734, head fb6b8e0c57, with the merge steward. Close when it merges.

## Closed

Merged in https://github.com/litlfred/qou/pull/18734 (head fb6b8e0c57, 2026-12-24 07:36Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `arxiv-math-0405508v1#theorem:4.3`: `geck_lambropoulou_theorem_4_3`, `BraidKnotOctonion/TypeBMarkov/Unique.lean`
