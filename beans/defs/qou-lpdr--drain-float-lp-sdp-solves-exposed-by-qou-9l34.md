---
# qou-lpdr
$schema: bean/1.0.0
title: 'Drain the float LP/SDP solves the widened nonexact-compute ratchet exposed'
status: in-progress
type: task
priority: normal
tags:
    - strangler
    - nonexact-compute
    - exact-solutions
created_at: 2026-12-11T19:55:00Z
updated_at: 2026-12-11T19:55:00Z
parent: qou-sdx0
---

qou-9l34 made linprog/milp/cp.Problem/clarabel.DefaultSolver count in the nonexact-compute `fit` cluster: 21 files, 51 hits admitted. Drain them with closed-form LPs and verified dual certificates (computations/exact_lp.py), exact in Q or at mp.dps with a recorded tolerance. Start with computations/pn_alpha_lp_dual.py, then tools/pyhecke/python/pyhecke/lp_dual_solver.py.

Done when: each drained file's `fit` count drops, its witness is re-stamped with no prediction change (or the change is reported), and the baseline is re-locked with --rebaseline.

Claimed 2026-12-11T19:55:00Z by thread 'Drain the strangulation milestones' (session_01VQDpPg2RGjqg4fd6gi7hFe), branch `claude/sleepy-sagan-34c977`, via a background sibling. Owner card 'Drain new LP hits (Recommended)', then 'do all. launch sibling'.
