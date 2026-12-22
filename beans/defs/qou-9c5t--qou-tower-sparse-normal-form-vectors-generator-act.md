---
# qou-9c5t
$schema: bean/1.0.0
title: 'qou-tower: sparse normal-form vectors, generator actions, word sweep, mod-p sweep'
status: completed
type: feature
priority: normal
tags:
    - compute
created_at: 2026-12-03T21:56:05Z
updated_at: 2026-12-22T22:39:52Z
parent: qou-2swo
---

Issue #11112. Skeleton landing with SparseVec, GeneratorAction trait, sweep, and a toy action test. Remaining: adapter from gs_basis::TemperleyLiebBasis (diagram indexing, Catalan ranking), the Bratteli path basis for the coloured mtower with the Kauffman-Lins rational gauge in s = q^(1/4) (entries in Z[s,s^-1]), mod-p sweep checked against the exact fmpq gate at q = 3/2 on PR #10969 witness rows (design note 10.5 first experiment, pre-register before running). F4 / Macaulay only later, for quotients with unknown basis.

2026-12-03: skeleton in PR #11114 (branch claude/project-thread-nw8u73). Stays open for the remaining items listed above.

2026-12-03 22:09Z: skeleton merged to main (PR #11114). Remaining items above still open.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed (thread "Clear stalled milestone items, part 2", https://claude.ai/code/session_01Qmmkt8g4fxNdSNvS5gDFek)
Remaining items: adapter from gs_basis::TemperleyLiebBasis, Bratteli path basis, mod-p sweep against the exact gate (preregistered first).

2026-12-22: Catalan ranking and the TL_n action are in PR #17398 (issue #17397). Left: the Bratteli path basis of the coloured tower and the preregistered mod-p sweep against the exact gate.

2026-12-22 (session 01Qmmkt8g4fxNdSNvS5gDFek): branch claude/qou-tower-modp-2026-12-22, head 0e82ca210d. (1) TL adapter and Catalan ranking were already on main. (2) New ColouredPaths: Bratteli path basis in a gauge without square roots, entries rational in q; s = q^(1/4) is not needed because the channel labels are even. (3) New sweep_program (open/close strands). (4) Preregistered gate at q = 3/2 passes: 12/12 TL programs for A = 2..4 against exact fmpq, 36/36 coloured traces against the arb engine, lifted mod-p values equal the exact ones. See computations/probes/tower_mod_p_gate/RESULT.md. Waiting for the owner's card on opening the PR. Still open: the GPU (WGSL) step and timing; F4 only for quotients with unknown basis.

## 2026-12-22 PR open
PR 17664 (issue 11112); owner tap 21:24Z, merge when checks pass.

## 2026-12-22 done
PR #17664 is on main (issue #11112 closed). All listed items are done: the Temperley-Lieb adapter, the Bratteli path basis and the preregistered mod-p sweep against the exact gate. Not part of this bean's list: a GPU version, and F4 for quotients whose basis is unknown.
