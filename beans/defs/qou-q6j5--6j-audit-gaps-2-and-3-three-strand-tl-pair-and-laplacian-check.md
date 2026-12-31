---
# qou-q6j5
$schema: bean/1.0.0
title: '6j audit gaps 2 and 3: three-strand Temperley-Lieb pair from the Jimbo operators; exact Laplacian check of the q-Racah recursion'
status: completed
type: task
priority: normal
tags:
    - mathlibext
    - six-j
created_at: 2026-12-31T21:30:00Z
updated_at: 2026-12-31T22:50:00Z
parent: qou-q6ji
---

Gaps 2 and 3 of docs/audits/2026-12-17-sixj-askey-vs-spectral-duality-connection.md. Claimed 2026-12-31 by https://claude.ai/code/session_01EucfRpt9tZKHoAX6iuAxzo (swarm item qou-sw31).

- 2026-12-31 21:30Z, gap 2, generic half DONE: PR https://github.com/litlfred/qou/pull/22239 (draft until the strangler diff is back), head 92c0dd7e786071bb09681c18a78d76ac608e86f9, branch claude/hecke-pair-tl-pair. QOU/Nuclear/HeckePairTemperleyLieb.lean: IsHeckePairAntisymmZero x y T1 T2 gives IsTLPair (x + y) (x - T1) (x - T2), and the braid relation. Any commutative ring, no matrix. lean-direct v4.35.0 exit 0; axioms propext, Quot.sound; KG check PASS.
- Gap 2, concrete half BLOCKED on an owner decision: showing that T1 q, T2 q of SpectralDualityTransferThree satisfy the antisymmetriser relation needs one new 8x8 entrywise computation. No existing theorem gives it (no braid or TL fact for T1, T2 on main; Slit_quad only gives it after dividing by a non-unit). The matrix-use ratchet forbids a new file using Matrix and forbids growing the count of SpectralDualityTransferThree.lean. Question for the owner (through the coordinator): allow one concrete lemma in that file, or leave gap 2 at the generic statement.
- Gap 3 (preregister, then run, the exact check of midP against coefUp + coefDn in the unitary gauge): not started.

- 2026-12-31 22:30Z: gap 2 generic half: PR 22239 READY (head 92c0dd7e786071bb09681c18a78d76ac608e86f9, label ready-to-merge; KG PASS, strangler clean, 16 ratchets).
- 2026-12-31 22:30Z: gap 3 DONE, NEGATIVE: PR https://github.com/litlfred/qou/pull/22243 (draft until the strangler diff is back), head 60bf20790b, branch claude/sg-row-sum-check. Preregistered (commit 7863460b77) exact check in the Racah-sum gauge: coefUp + midP + coefDn is not [2j][2j+1][2j+2] times a function of j4 alone; all 10311 pairs fail at delta = 3, 5, 7. Control added afterwards: the transcribed coefficients satisfy the proved recursion on 2891 tuples. Unitary and q-Racah polynomial gauges not tested. Audit sentence updated in the same PR.
- Left on this bean: the owner decision for the concrete half of gap 2 (see above). Close the bean when 22239 and 22243 merge and that decision is recorded.

- 2026-12-31 23:30Z: OWNER RULING relayed by the coordinator (card tap ~17:40Z on the gap 2 question): "C Endomorphism refactor first" ("Restate the three-strand operators as module endomorphisms, then prove it there."). Matrix count may only go down. Staged:
  - Stage 1, PR https://github.com/litlfred/qou/pull/22246 (draft until the strangler diff is back), head 584b7405cd8174f028559cf1dfc7334a9d5a96f7, branch claude/three-strand-braid-end: QOU/Nuclear/ThreeStrandBraidEnd.lean. slot12, slot23 (ring maps), braidEnd x y (R-check as Module.End on Fin 2 x Fin 2 -> R), T1End, T2End, Hecke relation for all three. No Matrix token. lean-direct v4.35.0 exit 0; KG PASS.
  - Stage 2, NOT yet a PR (needs 22239 and 22246 on main): antisymm1, antisymm2 for T1End, T2End (the q-antisymmetriser vanishes), then IsHeckePairAntisymmZero and IsTLPair. Both antisymmetriser proofs already compile against stage 1 (prototype kept by the session; proof is ext, fin_cases on the 8 basis indices, simp [T1End, T2End, braidEnd_apply], then ring1 or linear_combination c * hxy with c one of -(x f(0,1,0)), f(1,0,0)(y-x), -(x f(1,0,1)), f(1,1,0)(y-x) + x f(1,0,1), f(1,1,0)(y-x)).
  - Bridge to the Matrix T1 q, T2 q of SpectralDualityTransferThree: not started; only if it lowers that file's matrix count (idea: define T1 q as LinearMap.toMatrix' of T1End and re-derive T1_sq from T1End_sq).
- PR 22243 (gap 3) READY at 60bf20790bac43a7ecab89c2aa63cf68ff6c4894. PR 22237 (qou-mtrc probes) merged 17:23Z as 1de38063ec.

- 2026-12-31 22:30Z (real clock; the two notes above stamped 23:30Z and 22:30Z were written about 17:35Z and 17:22Z, my timestamps ran ahead):
  - Merged: PR 22239 (generic Hecke pair lemma) and PR 22243 (gap 3, negative), both 17:3xZ.
  - Stage 1 REWORKED, PR 22246 READY at 4942006e9122202624d5428f02600aeb127abafe: the first form (new file QOU/Nuclear/ThreeStrandBraidEnd.lean) crossed the pre-transcription ratchet (a new module with Module.End is a NEW post-transcription module, 0 -> 3). Remedy per the matrix-to-end skill: an existing tracked home. The End section now sits at the end of QOU/Nuclear/SpectralDualityTransferThree.lean (namespace QOU.Nuclear.ThreeStrand). Whole file compiles on v4.35.0; KG PASS; strangler clean (16 ratchets); no Matrix token added.
  - Stage 2, PR https://github.com/litlfred/qou/pull/22269 (draft until the strangler diff is back), head 2f55e30de106356d61e7f7c2e654ac4f831c5c67, branch claude/three-strand-tl-pair, STACKED on 22246: antisymm1, antisymm2, isHeckePairAntisymmZero, isTLPair, braid for T1End, T2End. Whole file compiles; KG PASS; axioms propext, Classical.choice, Quot.sound.
  - Left: the bridge T1End = toLin' (T1 q) etc. (only if it lowers the file's matrix count); not started. After 22246 lands, rebase 22269 onto main.

- 2026-12-31 23:00Z: stage 1 PR 22246 MERGED (eb56cd562dd). Stage 2 PR 22269 rebased onto main and READY at c8670e8c2dfdf0bfab87424674ae63e78d1e2496 (label ready-to-merge; KG PASS; strangler clean, 16 ratchets; sources identical to the compiled head). When it merges, gap 2 is closed in the End form; the only thing left on this bean is the optional bridge to the coordinate T1 q, T2 q (only if it lowers the matrix count). Close the bean then, or keep it for the bridge.

## Closed

2026-12-31: PR 22269 merged (true 2026-12-31T22:47:49Z b50e723877f). Gap 2 is closed in the Module.End form (QOU.Nuclear.ThreeStrand.isTLPair, .braid, in QOU/Nuclear/SpectralDualityTransferThree.lean); gap 3 is closed with a negative result (PR 22243). Merged for this bean: 22239, 22243, 22246, 22269. Not done, by choice: the equality of T1End, T2End with the coordinate operators T1 q, T2 q; by my estimate it would not lower the file matrix count, so it was not attempted. Open a new bean if it is wanted.
