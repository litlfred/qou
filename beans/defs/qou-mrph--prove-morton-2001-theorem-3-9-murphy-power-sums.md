---
# qou-mrph
title: Prove Morton 2001 (Skein theory and the Murphy operators), Theorems 3.9 and 4.1, in Lean
status: in-progress
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T20:29:10Z
updated_at: 2026-12-23T20:29:10Z
parent: qou-5vkl
---

Claims: `arxiv-math-0102098v1#theorem:3.9` and `#theorem:4.1`, cited in `lean/QOU/BraidsAndKnots/NucleonIdempotentModifiedTrace.lean`. No bean named them, and the citation audit counts them as not stated.

2026-12-23, claimed by "Prove cited information and knot results in Lean" (lane R5-N7, https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

Theorem 3.9: psi_n(P_m) - psi_0(P_m) = (s^m - s^-m) v^-m sum_j T(j)^m in the Hecke algebra H_n, where psi_n(X) puts X in C, the Homfly skein of the annulus, around the n strands.

Plan for the statement (20:55Z): work in a ribbon category C linear over a commutative ring, with an object E whose braiding satisfies the Hecke relation beta - beta^-1 = s - s^-1 and whose twist is the scalar v^-1. Main has these (`MathlibExt/RibbonPartialTrace.lean`: `ptrR`, `openHopf`). For X in End(E^m), psi_n(X) is the partial trace over E^m of (double braiding of E^n and E^m) followed by E^n tensor X. The h_j are the images of the row idempotents of the Hecke algebra ([j]! a unit), P_m comes from Newton's identity, and T(j) is the double braiding of the j-th strand around the earlier ones. The oriented skein category `OS(z,t)` (`BraidKnotOctonion/OS/`) is the universal example; main has no ribbon structure on it yet. Theorem 4.1 (the skein A is commutative) needs A as the trace-type quotient of the same category and comes second.

Open question before the statement: Lean has no Homfly skein of the annulus. Closed m-braids around n strands can be written in the Hecke algebra H_(n+m) with the conditional expectation to H_n; the skein algebra itself, which Theorem 4.1 is about, needs a definition. The statement goes to a second reader before the proof starts.

2026-12-23: Theorem 3.9 compiles (no sorry, standard axioms) as `morton_powerSum` in `lean/BraidKnotOctonion/MortonMurphyPowerSums.lean`, for every ribbon category linear over a commutative ring with the Homfly skein relation and twist v^-1. Not yet merged, and the statement has no second reader yet (asked "Clear stalled milestone items, part 1"; the proof was written before that reading). Still open: the same statement inside the oriented skein category `OS(z,t)`, which needs its braiding, duals and twist in Lean; and Theorem 4.1.

## Done when

- The statements are read against the source by an agent other than their writer, who signs here.
- The proofs are complete (no sorry, standard axioms), over a commutative ring.
