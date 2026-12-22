---
# qou-l46e
$schema: bean/1.0.0
title: leray-dss-galerkin-search producer crashes with IndexError
status: in-progress
type: bug
priority: normal
tags:
    - stabilization
created_at: 2026-12-22T21:40:00Z
updated_at: 2026-12-22T21:40:00Z
parent: qou-agvb
---

computations/probes/leray_dss_logphase_search.py raises IndexError (list index out of range) on main, and at 705609d9ac2 too, so the committed witness cannot be reproduced.

Found while tracing moved values for qou-agvb; details are in /mnt/project-files/moved-results-2026-12-22/README.md (section 3). Do not refresh the witness until the producer is fixed.

## 2026-12-22 21:50Z claimed
Claimed by the thread "Update the shape-of-a-drum work for the vacuum ring" (self-serve). This covers the producer fix only; the witness refresh waits for the owner card on moved values.
