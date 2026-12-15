---
# qou-qu2t
$schema: bean/1.0.0
title: 'Conjecture: qbeta_ck_truncation_canonical'
status: scrapped
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-04T01:49:55Z
updated_at: 2026-12-15T11:59:04Z
parent: qou-avtq
blocked_by:
    - qou-cds1
---

qbeta-ck-truncation-canonical.lean: existence of canonical anchor-independent c_k. Only c_2=-1 proved exact.


## 2026-10-10 — evidence re-check (verification sweep of `qou-avtq`)

**Verdict: BLOCKED.** The conjecture is stated over the C-frame ladder. Under D no ladder exists, and the existing c_3 is q0-dependent (2.98% anchor swing). Blocked on qou-cds1; the owner should decide whether to re-state it for D or retire it.

Evidence: `folio/.../appendix-qvalues/qbeta-ck-truncation-canonical.lean`: `QbetaCkTruncationCanonicalExists` is a §3b conjecture class. "sorry" occurs only in docstrings. Only c_2 = -1 is proved, and that is a `ring` tautology under C (red-team). Duplicate qou-7hfy is already scrapped into it.

Status: `todo` → `todo` (unchanged: edited today by another session, or held in-progress).
Checked against qou `main` at `77695711d2`. Probes were re-run only where cheap and decisive. A numeric result counts as evidence only where it reproduces and its precision exceeds the gap it decides; convention-C numbers are not evidence about convention-D claims.

## 2026-12-15 — reconciled (milestone drain round 2, qou-sfms, batch decay-mass-errors)
Checked against origin/main: not completed and not superseded. Where this bean's last progress came from a batch PR closed unmerged (2026-11-20 triage, #8531, or the 2026-11-29 reset), its Lean files and probes are not on main (checked by path). Stays todo. Grouped under drain theme T1-qbeta-ladder-stokes (theme cards in /mnt/project-files/milestone-drain-2026-12-15/batch-decay-mass-errors-cards/).

Scrapped as superseded (same drain, 2026-12-15): the conjecture block `qbeta-ck-truncation-canonical` (.md/.ts/.lean) is no longer in folio/ on origin/main 1292118838 (only stale audit witnesses name it), and the convention-D ladder it was waiting for exists exactly, with anchor-independent rungs in ℤ[1/6] (QOU/Nuclear/DFrameCkLadderExact.lean, PR #11616). Nothing deleted.
