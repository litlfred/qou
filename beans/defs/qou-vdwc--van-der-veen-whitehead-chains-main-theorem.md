---
# qou-vdwc
$schema: bean/1.0.0
title: 'van der Veen: the main theorem for every Whitehead chain W_{a,b,c,d} (arXiv math/0611181)'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-26T18:15:22Z
updated_at: 2026-12-26T18:15:22Z
parent: qou-nalu
---

Lean has the Whitehead link (a, b, c, d) = (0, 1, 1, 0) and the sums for b >= 2. This bean proves the source's results for all chains, a in Z, b >= 1, c, d >= 0:
- Lemma 1: the root-of-unity values from the tangle formula, for b = 1 and b >= 2 (zero for N even), and the tangle formula from the operators (`lemma1_ring` already has all four exponents over a commutative ring).
- Lemma 3: the maximal term, with its constant.
- Lemma 4, Lemma 5, main theorem: the asymptotic expansion up to a factor tending to 1, not only the growth rate; c + d >= 1 (for a = c = d = 0 the printed expansion fails: the value is N^2).
Not claimed: that the closed tangle is the link W_{a,b,c,d}, and its hyperbolic volume (octahedral decomposition, source's reference [10]).

Held by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [ ] The results compile without `sorry` or new axioms.
- [ ] The checks pass.
- [ ] An agent other than the author reads the statements against the source and signs here.
