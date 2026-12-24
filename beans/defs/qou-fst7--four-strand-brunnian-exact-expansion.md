---
# qou-fst7
$schema: bean/1.0.0
title: 'Four strands: exact H4 expansion of [[s1^2,s2^2],s3^2] and its trace order'
status: completed
type: task
priority: medium
tags:
    - filtration
    - hecke
created_at: 2026-12-17T13:37:44Z
updated_at: 2026-12-22T15:33:25Z
parent: qou-fst0
---

Probe T5: valuation of beta - 1 is exactly 3, degree-3 symbol supported on four 4-cycles with signs +,-,-,+. Formalise via commutator_sub_one_mem_filtration; compute the Ocneanu trace order in H4 (corpus: measured 6, MilnorOrderLawGeneral).


## 2026-12-22 claimed
Claimed by thread "Prove the Wulff stiffness limit" (lane B2 research, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA). Plan: beta - 1 = h^3 Y for the four-strand Brunnian commutator in any ring (commutator lemma twice), symbol = four 4-cycles, and exactness (Y not in hA) in the transfer-step representation on Perm (Fin 4) over Z[h]. Branch claude/fst7-four-strand-2026-12-22.


## 2026-12-22 proved on branch
Branch claude/fst7-four-strand-2026-12-22 (head e67c8e0), HeckeFourStrandBrunnian.lean: brunnian4_sub_one (beta - 1 = h^3 Y in any ring, explicit Y, axioms propext only), beta4_sub_one, quot4_symbol (Y mod h has coefficient 1 at s3s2s1 on delta_1), brunnian4_not_mem_F4 (beta - 1 not in h^4 A in the transfer-step model over Z[h]). Strangler clean (stage T2, AddMonoid.End). Remaining: the Ocneanu trace order of tr(beta) - 1 (measured h^6). PR waits on the owner card.
- 2026-12-22 (session_01Qmmkt8B5tfg6onU4LmB8aA): owner approved; draft PR #17413 (issue #17412) proves valuation exactly 3. Trace order h^6 still open.
- 2026-12-22: PR #17413 merged: valuation exactly 3 proved. Still open: the order of tau(beta4) - 1.
- 2026-12-22 (session_01Qmmkt8B5tfg6onU4LmB8aA): branch claude/fst7-trace-order-2026-12-22 @ 910cc15203a proves trace_commutator (tau of [1+h^a U, 1+h^b V] is 1 mod h^{2(a+b)}) and trace_brunnian4_exact: tau(beta4) - 1 = h^6 s, s = 2(1 - z^2) mod h (hypothesis: tau mod h is the S4 Markov trace). Strangler clean. Owner card to open+merge pending.
- 2026-12-22: PR #17651 merged: tau(beta4) - tau(1) = h^6 s, s = 2(1 - z^2) mod h; order exactly 6. Docstring follow-up PR #17727. Closed.
