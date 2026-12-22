---
# qou-l46e
$schema: bean/1.0.0
title: leray-dss-galerkin-search producer crashes with IndexError
status: todo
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
