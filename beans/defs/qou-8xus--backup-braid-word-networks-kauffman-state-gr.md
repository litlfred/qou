---
# qou-8xus
$schema: bean/1.0.0
title: "Backup braid-word networks: Kauffman state graph and TL diagram-basis graph"
status: completed
type: task
created_at: 2026-11-29T18:05:00Z
updated_at: 2026-12-19T03:50:00Z
parent: qou-tpzf
---

Owner chose the electrical-generator construction for braid word -> network (2026-11-29) and asked to keep the others as backups: (B) Kauffman state graph of the closed braid, states surviving mod t^(k+1), edges = single smoothing flips; (C) TL diagram-basis graph, vertices = diagrams in the word's expansion mod t^(k+1), edges = multiplication by one e_i. Record conductance rules and compare with (A) on gamma gamma.
## Done when
For gamma gamma in TL_3, each backup graph is written down with its levels, and its pi_0, b_1 per level are compared with construction (A).

## 2026-12-13 — backups B and C run on gamma gamma (PR #13906, scope-(a), Conditional)
Reading: gamma gamma = sigma0 sigma1^-1 sigma0 sigma1^-1 in electrical TL_3; A = one +/-t edge per letter (Lam–Pylyavskyy, e' = -e, owner card 2026-12-12). (pi_0, b_1) at k=1..4: A (1,2) throughout; B all states (1,0),(1,6),(1,14),(1,17); B nonzero states (1,0),(1,4),(1,6),(1,7); C (1,0) throughout (tree, 5 vertices). Neither backup reproduces A's two cycles. Not closed: closing is human-only; A's definition is my reading of qou-nlit, not a stated definition.

## 2026-12-19 — completed (bean triage, thread "Drain open beans and epics")
Done-when met: backups B and C were written down on gamma gamma in TL_3 with pi_0 and b_1 per level and compared with A (PR #13906, commit 854e5ef651 on main). Neither reproduces A's two cycles; A stays the construction.
