---
# qou-ca27
$schema: bean/1.0.0
title: cable-cut-rank producer times out at 600 s
status: in-progress
type: bug
priority: normal
tags:
    - stabilization
created_at: 2026-12-22T21:40:00Z
updated_at: 2026-12-22T23:45:00Z
parent: qou-agvb
---

computations/probes/cable_cut_rank/cable_cut_rank_probe.py is still running at 600 s and has written only 27 of the 33 rows. Find the slow case, then make it faster or give it a resumable run.

Found while tracing moved values for qou-agvb; details are in /mnt/project-files/moved-results-2026-12-22/README.md (section 3). Do not refresh the witness until the producer is fixed.

## 2026-12-22 21:50Z claimed
Claimed by the thread "Update the shape-of-a-drum work for the vacuum ring" (self-serve). This covers the producer fix only; the witness refresh waits for the owner card on moved values.

## 2026-12-22 23:45Z slow case found
A full run (no timeout) reached A=6 at 2774 s and then the container restarted. Timings: every A=3..5 case is under 1 s; at A=6 the gg chains take about 265 s each, and **A=6 sequential capture over p:pin takes 1742 s** (prefix [1, 2, 5, 10, 2], best order 10). The sequential-capture cases at A=6 are the slow ones. Rerunning detached to finish the remaining rows; the fix is a resumable run that writes each row as it completes.
