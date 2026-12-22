---
# qou-ca27
$schema: bean/1.0.0
title: cable-cut-rank producer times out at 600 s
status: todo
type: bug
priority: normal
tags:
    - stabilization
created_at: 2026-12-22T21:40:00Z
updated_at: 2026-12-22T21:40:00Z
parent: qou-agvb
---

computations/probes/cable_cut_rank/cable_cut_rank_probe.py is still running at 600 s and has written only 27 of the 33 rows. Find the slow case, then make it faster or give it a resumable run.

Found while tracing moved values for qou-agvb; details are in /mnt/project-files/moved-results-2026-12-22/README.md (section 3). Do not refresh the witness until the producer is fixed.
