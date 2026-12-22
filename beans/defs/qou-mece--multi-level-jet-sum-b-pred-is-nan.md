---
# qou-mece
$schema: bean/1.0.0
title: multi-level-jet-sum producer prints nan for every B_pred
status: in-progress
type: bug
priority: normal
tags:
    - stabilization
created_at: 2026-12-22T21:40:00Z
updated_at: 2026-12-22T21:40:00Z
parent: qou-agvb
---

computations/multi_level_jet_sum.py on main prints B_pred = nan and |Δm/m| = nan for all ten atoms, and says 'Jet-level multi-level summation is STUBBED'. The committed witness still holds the old finite values. The paper sim block sim:multi-level-jet-sum (mass-theory/multi-level-jet-sum-sim) shows this output. Find where the nan comes from, fix it, then refresh the witness and the sim text.

Found while tracing moved values for qou-agvb; details are in /mnt/project-files/moved-results-2026-12-22/README.md (section 3). Do not refresh the witness until the producer is fixed.

## 2026-12-22 21:50Z claimed
Claimed by the thread "Update the shape-of-a-drum work for the vacuum ring" (self-serve). This covers the producer fix only; the witness refresh waits for the owner card on moved values.
