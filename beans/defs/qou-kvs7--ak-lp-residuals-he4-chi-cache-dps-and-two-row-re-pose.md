---
# qou-kvs7
$schema: bean/1.0.0
title: 'a-K LP residuals: He-4 chi-cache producer at 50 dps, and the LP re-pose on the two-row quotient'
status: todo
type: task
priority: normal
tags:
    - compute-accuracy
created_at: 2026-12-03T13:30:00Z
updated_at: 2026-12-03T13:30:00Z
parent: qou-s028
---

Split out of `qou-ssf9` on 2026-12-03 so the trace bean can close. Both items were listed as "still open (not done here)" in `qou-ssf9` (2026-11-25, PR #9438) and in `qou-fu8c`, which is `completed` while its own note still says the re-pose is open.

1. **He-4 chi-cache precision.** The He-4 chi-cache producer computes at 50 dps against the 80-dps contract. This is a precision increase (exemption 1 of ask-owner-before-changing), but the producer is long-running.
2. **Re-pose the a-K LP on the two-row quotient.** This is a modelling choice: under convention D the l>=3 rows carry y=0, so the dual is not identified there. Whether the LP should be stated on the quotient is an owner question. Do not do it without a ruling.

Session: https://claude.ai/code/session_0151ZZJy1AVkFZ7kVUxgipSw
