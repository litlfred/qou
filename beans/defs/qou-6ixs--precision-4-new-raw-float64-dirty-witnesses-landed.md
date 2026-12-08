---
# qou-6ixs
$schema: bean/1.0.0
title: 'PRECISION: 4 new raw-float64-dirty witnesses landed on main from other sessions (qns-backscatter, gswz_epsm x2, qbeta-g3-aomega)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-14T19:10:14Z
updated_at: 2026-11-24T11:20:33Z
parent: qou-9nnz
---


## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8287, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

Verified on origin/main (8ec51e68547): all 4 named witnesses (qns-backscatter, gswz_epsm x2, qbeta-g3-aomega) resolved in #5025 & 511a8b8949f; live witness_raw_float64_audit.py exits 0 with NEW dirty witnesses = 0 and REGRESSED = 0.
