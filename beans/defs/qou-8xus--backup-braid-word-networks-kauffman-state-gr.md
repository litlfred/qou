---
# qou-8xus
$schema: bean/1.0.0
title: "Backup braid-word networks: Kauffman state graph and TL diagram-basis graph"
status: completed
type: task
created_at: 2026-11-29T18:05:00Z
updated_at: 2026-12-31T15:44:25Z
parent: qou-tpzf
---

Owner chose the electrical-generator construction for braid word -> network (2026-11-29) and asked to keep the others as backups: (B) Kauffman state graph of the closed braid, states surviving mod t^(k+1), edges = single smoothing flips; (C) TL diagram-basis graph, vertices = diagrams in the word's expansion mod t^(k+1), edges = multiplication by one e_i. Record conductance rules and compare with (A) on gamma gamma.
## Done when
For gamma gamma in TL_3, each backup graph is written down with its levels, and its pi_0, b_1 per level are compared with construction (A).

## 2026-12-13 — backups B and C run on gamma gamma (PR #13906, scope-(a), Conditional)
Reading: gamma gamma = sigma0 sigma1^-1 sigma0 sigma1^-1 in electrical TL_3; A = one +/-t edge per letter (Lam–Pylyavskyy, e' = -e, owner card 2026-12-12). (pi_0, b_1) at k=1..4: A (1,2) throughout; B all states (1,0),(1,6),(1,14),(1,17); B nonzero states (1,0),(1,4),(1,6),(1,7); C (1,0) throughout (tree, 5 vertices). Neither backup reproduces A's two cycles. Not closed: closing is human-only; A's definition is my reading of qou-nlit, not a stated definition.

## 2026-12-31 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

COMPLETED, verified on origin/main 8238b4b1a4: PR #13906 (commit 854e5ef651, 2026-12-18) landed the preregistration, the probe and the result. File: computations/**/electrical/braid_word_network_backups_probe.py, prereg docs/audits/2026-12-12-braid-word-network-backups-prereg.md. That meets the done-when: backups B (Kauffman states) and C (TL diagram basis) are written down for γγ in TL_3, with (π₀, b₁) per level compared with construction A. The result (neither backup reproduces A) is recorded in the 2026-12-13 note above.
