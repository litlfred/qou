---
# qou-d00i
$schema: bean/1.0.0
title: 'Probe: derivation-vs-fit scan, 0/1-param candidates miss ratio −0.1738'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-26T01:05:25Z
updated_at: 2026-11-29T10:09:40Z
parent: qou-trd0
---


## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8419, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.



## 2026-11-29 — closed by the Stability drain (landed)
Evidence (checked on main 84c93f9fc): Probe on main: computations/deltalambda/deltalambda_additive_signchanging_term_probe.py pre-registers 0/1-param candidates vs M3/M4; witness deltalambda-additive-signchanging-term.witness.json carries M3_over_M4 = -0.173845571351 and target_ratio per candidate.
Session: https://claude.ai/code/session_01Qmmkt8PtLJPsYmWHkqQQp4
