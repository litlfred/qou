---
# qou-tgal
$schema: bean/1.0.0
title: 'Albuquerque-Majid, Quasialgebra structure of the octonions: prove every numbered result'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - cited-result
created_at: 2026-12-23T05:15:54Z
updated_at: 2026-12-23T11:47:25Z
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

2026-12-23: PR #18053 merged (e6f83dc8b8d4), issue #18045 closed. Follow-up under the owner's words of 07:17Z ("If a proof is over a field, reprove COMMRING r"): branch `claude/octonion-commutative-ring-2026-12-23` restates the simplicity results 3.6, 3.7, 4.4, 5.1, 5.3, 5.5 over a commutative ring (the coefficient ideals are all the ideals; simple if and only if the ring is a field). Checks pass; waits for the owner's card.

PR #18192 opened, approved by the owner (2026-12-23 09:09Z) and handed to the merge steward.

2026-12-23: PR #18192 merged to main. The result is proved in Lean over every commutative ring, standard axioms. Closed by thread "Clear stalled milestone items, part 1", https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE
