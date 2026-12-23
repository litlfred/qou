---
# qou-b56c
$schema: bean/1.0.0
title: "bpp-a-dependence-bound: 4 assertions fail on main"
status: in-progress
type: bug
priority: normal
tags:
    - stabilization
created_at: 2026-12-22T21:40:00Z
updated_at: 2026-12-23T10:07:00Z
parent: qou-agvb
---

computations/probes/bpp_a_dependence_bound_probe.py exits 1. kappa_A3 is 16.91, not the committed 3.45, and the two constructions are 372% apart, not 3.6%. allPassed is false. The witness was already stale at the history root (705609d9ac2), so no commit in history moves it. Decide whether the probe or its old conclusion is wrong.

Found while tracing moved values for qou-agvb; details are in /mnt/project-files/moved-results-2026-12-22/README.md (section 3). Do not refresh the witness until the producer is fixed.

- **2026-12-23T10:07:00Z (antigravity swarm):** Claimed (`todo -> in-progress`) by Worker 5 (branch `antigravity/b56c-bpp-a-dependence-bound-2026-12-23`): diagnose `computations/probes/bpp_a_dependence_bound_probe.py` (`kappa_A3 = 16.91` vs committed `3.45`, 372% vs 3.6%) and determine whether the producer has a bug or the old conclusion was superseded by production changes.
