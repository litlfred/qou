---
# qou-lk41
$schema: bean/1.0.0
title: 'Lukac (math/0110119) Lemma 4.1: the closure of a Hecke idempotent is an eigenvector of the meridian map'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T23:20:00Z
updated_at: 2026-12-27T23:20:00Z
---

Lane R5-N1 (stabilization milestone), thread "Prove cited quantum-group results in Lean". Issue #17388.

Lemma 4.1: Gamma(Q_lambda) = c_lambda Q_lambda, where Q_lambda is the closure in the annulus of the Hecke idempotent of lambda. Theorem 7.2 (the determinant S_lambda) is a separate result and is proved in the batch with DR-3407.

## Done when
- [ ] Lemma 4.1 in Lean for every Young diagram, over a commutative ring, without sorry
- [ ] claim record and tag; the audit shows the claim as proved

2026-12-27: Lemma 4.1 is proved (`lukac_idempotent_meridian`, `BraidKnotOctonion/OS/LukacIdempotent.lean`; axioms propext, Classical.choice, Quot.sound), with Theorem 7.2, on local branch claude/cited-results-habiro-definitions, commit 4830ea689b. Audit: proved. Ratchets running, own PR after an owner card.

2026-12-28: PR #21137, head 0d1edfb371 (DR-3407), handed to the merge steward.

2026-12-28: closed. PR #21137 merged 02:35:22Z (729bc19a6d): Lukac, Lemma 4.1 and Theorem 7.2 are on main and listed as proved by the cited-result audit.
