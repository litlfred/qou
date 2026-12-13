---
# qou-8zve
title: 'SM gap (ledger C9): W36 witness precision metadata and provenance hash disagree'
status: todo
type: task
priority: low
tags:
    - sm-closure
created_at: 2026-12-13T12:23:39Z
updated_at: 2026-12-13T12:23:39Z
parent: qou-4iop
---

## Gap
W36 witness records compute_dps 70/output_dps 60 in precisionMetadata but work_dps 95/out_dps 85 in parameters; ACCURACY.md hash 3189d4c85e9b differs from scriptHash b5f22c052faf.

## Lean class / file
SM-36 witness (W36)

## What would discharge it
Re-run the producer under the precision gates and regenerate ACCURACY.md provenance. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
unowned

## Source
PR 14055 §7 C9. Epic qou-4iop, milestone qou-htfv.
