---
# qou-nwhg
$schema: bean/1.0.0
title: 'FALSE STOP: the raw-float64 ratchet is REGRESSED:3 on PRISTINE main — a branch must diff against a main baseline, not the committed baseline JSON'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-08T04:07:55Z
updated_at: 2026-11-24T13:03:44Z
parent: qou-9nnz
---


## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-09-08 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8381, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.



## 2026-11-24 — Tranche 3 origin/main reconciliation

Verified on origin/main (acb646cc6fe): witness_raw_float64_audit.py and blocking precision-gates.sh raw-float64 ratchet exit 0 (NEW: 0, REGRESSED: 0) on pristine origin/main (#9303, 52823c58a80).
