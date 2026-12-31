---
# qou-q6j5
$schema: bean/1.0.0
title: '6j audit gaps 2 and 3: three-strand Temperley-Lieb pair from the Jimbo operators; exact Laplacian check of the q-Racah recursion'
status: in-progress
type: task
priority: normal
tags:
    - mathlibext
    - six-j
created_at: 2026-12-31T21:30:00Z
updated_at: 2026-12-31T21:30:00Z
parent: qou-q6ji
---

Gaps 2 and 3 of docs/audits/2026-12-17-sixj-askey-vs-spectral-duality-connection.md. Claimed 2026-12-31 by https://claude.ai/code/session_01EucfRpt9tZKHoAX6iuAxzo (swarm item qou-sw31).

- 2026-12-31 21:30Z, gap 2, generic half DONE: PR https://github.com/litlfred/qou/pull/22239 (draft until the strangler diff is back), head 92c0dd7e786071bb09681c18a78d76ac608e86f9, branch claude/hecke-pair-tl-pair. QOU/Nuclear/HeckePairTemperleyLieb.lean: IsHeckePairAntisymmZero x y T1 T2 gives IsTLPair (x + y) (x - T1) (x - T2), and the braid relation. Any commutative ring, no matrix. lean-direct v4.35.0 exit 0; axioms propext, Quot.sound; KG check PASS.
- Gap 2, concrete half BLOCKED on an owner decision: showing that T1 q, T2 q of SpectralDualityTransferThree satisfy the antisymmetriser relation needs one new 8x8 entrywise computation. No existing theorem gives it (no braid or TL fact for T1, T2 on main; Slit_quad only gives it after dividing by a non-unit). The matrix-use ratchet forbids a new file using Matrix and forbids growing the count of SpectralDualityTransferThree.lean. Question for the owner (through the coordinator): allow one concrete lemma in that file, or leave gap 2 at the generic statement.
- Gap 3 (preregister, then run, the exact check of midP against coefUp + coefDn in the unitary gauge): not started.
