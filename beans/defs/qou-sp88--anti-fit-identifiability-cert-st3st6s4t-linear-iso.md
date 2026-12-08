---
# qou-sp88
$schema: bean/1.0.0
title: 'Anti-fit identifiability cert: (s,t)↦(3s−t,6s−4t) linear iso det=−6'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-26T01:05:25Z
updated_at: 2026-11-29T10:09:41Z
parent: qou-trd0
---


## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8419, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.



## 2026-11-29 — closed by the Stability drain (landed)
Evidence (checked on main 84c93f9fc): deltalambda_additive_signchanging_term_probe.py:191-200 computes the (s,t)->(3s-t,6s-4t) FIT with det = -6; witness field det_of_2x2_map is '-6.0'.
Session: https://claude.ai/code/session_01Qmmkt8PtLJPsYmWHkqQQp4
