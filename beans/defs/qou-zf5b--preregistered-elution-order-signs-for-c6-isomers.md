---
# qou-zf5b
$schema: bean/1.0.0
title: Preregistered elution-order signs for C6 isomers
status: scrapped
type: task
priority: low
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-zfe5
---

Sign test: order of n-hexane, 2-methylpentane, 3-methylpentane, 2,2-dimethylbutane, 2,3-dimethylbutane, cyclohexane,
benzene on squalane. Only after zf5a gives a route; record the route before reading the WebBook values.

Preregistration rule: see milestone qou-zfm0.


## Note 2026-12-19 (zfm0 drain), not run
Observable, pass bar and the missing input are fixed in computations/benchmarks/PREREGISTRATION_blocked_zfm0.md (commit 5789165b6, branch claude/project-thread-847z3v). Not run: the QOU input named there does not exist yet.

## Narrowed 2026-12-19
See docs/audits/2026-12-19-zfm0-blocked-narrowing.md (branch claude/project-thread-847z3v) for the literature and the narrowed blocker of this bean.


## Triage 2026-12-22 (Bohr thread, https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z), not run
Still waits on qou-zf5a (a route for the C6 elution order).

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `scrapped` (preserved/merged into `qou-zfm0`). Deferred with parent `qou-zfe4..6` per owner Option B (2027-01-01); benchmark scope & London-dispersion blocker preserved in `qou-zfm0`.
