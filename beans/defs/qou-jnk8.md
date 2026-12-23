---
# qou-jnk8
$schema: bean/1.0.0
title: 'Prove Jones 1985 theorems 8 and 10 and corollaries 9 and 11 in Lean'
status: in-progress
type: task
priority: normal
tags:
    - lean-formalisation
    - cited-result
created_at: 2026-12-23T03:35:00Z
updated_at: 2026-12-23T03:35:00Z
parent: qou-fpjy
---

Library: s0273-0979-1985-15304-2. A braid in the kernel of the Jones representation at t = e^(2 pi i/k), k > 3, has the
least number of strands for its closure (8); the same for words whose exponents have a common divisor (9); the trace
invariant detects the kernel at roots of unity (10) and at transcendental t (11).

## Done when
Each is a Lean theorem with standard axioms only, as general as it holds, and the library entries point to it.

2026-12-23: claimed and PROVED on closed braids, branch `claude/jones-kernel-braid-index-2026-12-23`
(thread "Clear stalled milestone items, part 1", https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE).
- `HeckeTemperleyLieb/TLPositiveTrace`: positive Markov traces over any ordered commutative ring with involution.
- `QOU/BraidsAndKnots/JonesTraceKernel`, `JonesRepBaseChange`; `QOU/Transcendental/BraidsAndKnots/JonesBraidIndex`, `JonesGenericKernel`.
- Left open: 8 and 9 are for closures up to the Markov moves; for links up to isotopy they need Markov's theorem.
  Theorem 7 is not done.
- Next: ratchets, knowledge-graph check, owner card.
