---
# qou-zf4a
$schema: bean/1.0.0
title: Angles of every CCCBDB AXnEm molecule
status: completed
type: task
priority: normal
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2026-12-19T03:41:38Z
parent: qou-zfe4
---

Extend Table 3.3b with the existing q-weighted VSEPR models to the CCCBDB list, preregistered per class (AX2E2, AX3E1, ...).
The H2S sp3/pure-p switch stays Selected until derived; report both readings without choosing by the miss.

Preregistration rule: see milestone qou-zfm0.


## Result 2026-12-19 (zfm0 drain)
Preregistered and run on 16 CCCBDB AXnEm molecules (both readings for rows >= 3). RESULT: computations/benchmarks/RESULT_vsepr_angles_zf4a.md (branch claude/project-thread-847z3v). Passes (2 deg): AX4E0 Hyb 2/2, PureP 0/1; AX3E1 Hyb 2/7, PureP 2/4; AX2E2 Hyb 2/6, PureP 2/3. Hydrides: row 2 fit Hyb, rows 3-4 lone-pair hydrides fit PureP to ~1 deg, SiH4 fits Hyb. Halides miss (ligand not in model). The sp3/pure-p switch stays Selected. Closed: preregistered, run, recorded.
