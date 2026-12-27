---
# qou-zf5a
title: Derive a dispersion (London) interaction between molecules
status: in-progress
type: task
priority: normal
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2026-12-27T06:17:14Z
parent: qou-zfe5
---

Derivation task, blocker of zfe5 and zfe6. Goal: C6-type coefficient ratios or polarizability ratios from QOU with no fit;
dimensionless target: alpha(C_nH_2n+2)/alpha(CH4) and C6 ratios.

Preregistration rule: see milestone qou-zfm0.


## Note 2026-12-19 (zfm0 drain), not run
Observable, pass bar and the missing input are fixed in computations/benchmarks/PREREGISTRATION_blocked_zfm0.md (commit 5789165b6, branch claude/project-thread-847z3v). Not run: the QOU input named there does not exist yet.

## Narrowed 2026-12-19
See docs/audits/2026-12-19-zfm0-blocked-narrowing.md (branch claude/project-thread-847z3v) for the literature and the narrowed blocker of this bean.



## 2026-12-27 06:19Z claimed
Claimed by 'Derive shell closures and magic numbers': derive the missing QOU input named in the preregistration from the postulates, prove the structural part in Lean, then run the preregistered comparison outside the proofs.
