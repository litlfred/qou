---
# qou-zf1b
title: Hydrogen fine structure and Balmer line strengths
status: todo
type: task
priority: normal
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2026-12-19T05:54:48Z
parent: qou-zfe1
---

Blocked. Needs (1) a QOU derivation of the Dirac/Sommerfeld level formula, observable (E(2P3/2) - E(2P1/2)) / (R_inf h c)
= alpha^2/16 at leading order; (2) dipole matrix elements of the Coulomb states, observable A(3->2)/A(4->2). The discharge
colour (Balmer decrement) depends on plasma conditions and is not a zero-fit target; Einstein-A ratios are.

Preregistration rule: see milestone qou-zfm0.


## Note 2026-12-19 (zfm0 drain), not run
Observable, pass bar and the missing input are fixed in computations/benchmarks/PREREGISTRATION_blocked_zfm0.md (commit 5789165b6, branch claude/project-thread-847z3v). Not run: the QOU input named there does not exist yet.

## Narrowed 2026-12-19
See docs/audits/2026-12-19-zfm0-blocked-narrowing.md (branch claude/project-thread-847z3v) for the literature and the narrowed blocker of this bean.


2026-12-19: O2 Balmer A ratio PASS. Prediction 10691175744/2041015625 = 5.23816458 (exact, committed 3190287d3 before data), NIST ASD 5.23808393, rel +1.5e-5 vs 5 % bar. Uses PR 15815 dipole table. O1 fine structure still blocked; bean stays open. PR 15791 head 9558573d5.
