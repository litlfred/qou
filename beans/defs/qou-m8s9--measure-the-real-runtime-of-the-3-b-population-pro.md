---
# qou-m8s9
$schema: bean/1.0.0
title: Measure the real runtime of the 3 B-population producers that exceeded 300s
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-28T15:43:19Z
updated_at: 2026-11-29T10:23:59Z
parent: qou-5vkl
---

audits/term5_aK_audit.py, garside-irrep-qvalues.py and qbeta/qbeta_h4_route_a_gate_probe.py each exceeded the 300 s per-producer budget in the B-population sweep. 300 s is a BOUND, not a runtime - a TIMEOUT is neither UNCHANGED nor SUBSTANTIVE, it is an absence of measurement, and must not be reported as either. Re-run each under a budget that lets it finish and record the actual wall time, then decide whether its witness is drainable. PR #5889.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.
