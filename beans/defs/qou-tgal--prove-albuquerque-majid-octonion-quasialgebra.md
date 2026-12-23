---
# qou-tgal
$schema: bean/1.0.0
title: 'Albuquerque-Majid, Quasialgebra structure of the octonions: prove every numbered result'
status: in-progress
type: task
priority: normal
tags:
    - lean-formalisation
    - cited-result
created_at: 2026-12-23T05:15:54Z
updated_at: 2026-12-23T06:22:12Z
parent: qou-fpjy
---

arXiv:math/9802116 is cited by the octonion block. None of its 32 library rows had a Lean proof; their links pointed to
unrelated declarations.

## Done when
Each numbered result is proved in Lean in the generality in which it holds, and its library row says so.

2026-12-23: branch `claude/twisted-group-algebras-2026-12-23` (thread "Clear stalled milestone items, part 1",
https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE).
- Sections 3, 4 and 5 and Corollary 2.4 proved over commutative rings (`MathlibExt/TwistedGroupAlgebra`).
- Proposition 5.3 is false as printed for two of the eight matrices; Proposition 4.4 has a misprint in the 16-onion formula.
- Open: Proposition 2.2 for a general dual quasi-Hopf algebra, the categorical half of 2.5, section 6, section 7.

2026-12-23 (session_01Qmmkt7PMZNBmBucEeLrTrE): sections 2, 6 and 7 of Albuquerque-Majid added on branch claude/quasi-associative-linear-algebra-2026-12-23 (a8ef840c9b), which contains the earlier branch claude/twisted-group-algebras-2026-12-23. All 29 numbered statements have Lean proofs. Corrected as printed: 4.4 (quartic term), 5.3 (two Hadamard matrices), 6.1/6.2/6.4/6.5 (no antipode in general, so bialgebra in place of Hopf algebra), 6.8 last sentence (the quasi-commutative quotient is not the commutative one). Waits on the owner's card; close after merge.
