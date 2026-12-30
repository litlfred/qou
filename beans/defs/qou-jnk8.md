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
updated_at: 2026-12-30T00:01:49Z
parent: qou-6qbv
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

2026-12-23: theorem 7 is proved too (every n, and the example: all but finitely many powers of s_1^-1 s_2 s_3), branch claude/jones-theorem-7-2026-12-23, which contains the first branch; ratchets 0 of 14, KG check PASS at 1dc813242d1d. One owner card for all is out. The other Jones 1985 thread holds theorems 2, 3, 5, 12, 14, 16, 19, 21, 22; no overlap.

2026-12-23: PR #18050 merged (68c904c6e882), issue #18040 closed: Theorems 7, 8, 10 and Corollaries 9, 11 are on main. Still open, so the bean stays open: 8 and 9 are proved for closures up to the Markov moves; for links up to isotopy they need Markov's theorem, which has no Lean proof.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from task `qou-fpjy` to nearest legal ancestor `qou-6qbv` (`task` cannot have a `task` parent).
