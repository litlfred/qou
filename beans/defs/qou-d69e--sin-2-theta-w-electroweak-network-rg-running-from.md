---
# qou-d69e
$schema: bean/1.0.0
title: 'sin^2 theta_W: electroweak network RG running from sin^2 theta_W(0) = 3/8 to M_Z (ACCURACY Table 3.7c row still Open)'
status: completed
type: task
priority: normal
tags:
    - accuracy-frontier
    - electroweak
    - unstaffed
parent: qou-20sx
created_at: 2026-12-10T15:00:00Z
updated_at: 2026-12-16T14:51:53Z
---

Opened 2026-12-10 by the accuracy-headline rewire thread (branch `claude/accuracy-headline-rewire-2026-12-10`) from the owner's 2026-12-09 discussion ("anything outstaning on accuract? Q_alpha bad still") and the 2026-12-10 instruction to analyse that discussion and pick up the work. Tracking only: no thread is working this yet. Zero-fit rule applies (NO FITTING, EXCEPT CAL-1/2/3; pre-register arms; `selected = "none"`).

**Gap.** ACCURACY.md Table 3.7c 'Electroweak Cartan neutral-current projection' gives sin^2 theta_W(0) = 3/8 on the post-tau module trace and is marked 'Potential Prediction (Open network RG running to M_Z)' against 0.23122 +- 0.00004 (PDG 2024, MS-bar at M_Z). Completed beans qou-ac0w, qou-w4e2 and qou-w5e5 built 1-loop / two-coupling projective GQW running and a two-stage threshold, but the scored row has not been connected to them, so the comparison is still not made.

**Done when.** Either the existing projective running is shown to be the network RG this row needs (and wired, with its status), or the network RG is derived; compared at M_Z only. Related: qou-zd6l (Weinberg-angle carrier has no instance).
- **Closed 2026-12-16T14:51:53Z:** Rebase-merged on `main` via PR `#15176` (`d6dcb984091`).
