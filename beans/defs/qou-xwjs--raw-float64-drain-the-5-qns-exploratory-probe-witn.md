---
# qou-xwjs
$schema: bean/1.0.0
title: 'raw-float64 drain: the 5 qns exploratory probe witnesses (backscatter/tail-pileup/amplitude-step/crow-efolds/dissipation-scale/nonlocal-transfer — now 6) carry float64 — mpf-carry the summary fields at the producer or record a probe-tier disposition; NEW-dirty on the ratchet'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-15T03:04:33Z
updated_at: 2026-12-15T12:06:27Z
parent: qou-9nnz
---


## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8391, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-15: completed (milestone drain, round 2)
The bean asked for either mpf-carried summary fields or a recorded probe-tier disposition. The disposition is on record: both remaining qns witnesses (backscatter-sustainment, 19 fields; tail-pileup, 17 fields) declare `precision_tier: float64-integrator`, the owner-approved carve-out of 2026-08-15 (qou-7kq3) for float64 ODE integrators, where the integrator is the source. On main at 1292118838, `computations/witness_raw_float64_audit.py --no-write` lists them under that carve-out (36 fields in 2 witnesses), with 0 new dirty witnesses and 0 regressed. The other qns probes (amplitude-step, crow-efolds, dissipation-scale, nonlocal-transfer) are no longer dirty. Both witnesses are fresh: scriptHash matches the live producer.
