---
# qou-zf4b
$schema: bean/1.0.0
title: Organic toolbox enthalpies vs CCCBDB
status: scrapped
type: task
priority: low
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-zfe4
targets:
    - 'conj:organic-gb-confinement-toolbox-hypothesis'
---

Conditional on conj:organic-gb-confinement-toolbox-hypothesis. Observables: Delta_f H differences / E_h for alkane isomers and
rings already in Table 3.3b rows B1-B8, widened to CCCBDB.

Preregistration rule: see milestone qou-zfm0.


## Note 2026-12-19 (zfm0 drain), not run
Observable, pass bar and the missing input are fixed in computations/benchmarks/PREREGISTRATION_blocked_zfm0.md (commit 5789165b6, branch claude/project-thread-847z3v). Not run: the QOU input named there does not exist yet.

## Partial run 2026-12-19 (branch claude/project-thread-847z3v)
Preregistered the Table 3.3b B3 branching formula on 12 held-out C6/C7 alkane isomers vs NIST WebBook. Sign 12/12, bar 2.0 kJ/mol 6/12, most-stable isomer 1/2 (C7 wrong). Fails overbind crowded isomers: the gauche floor counts edges one at a time. RESULT_alkane_isomers_zf4b.md. Open: rings, wider CCCBDB set, a crowding term.


## Triage 2026-12-22 (Bohr thread, https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z), not run
Still conditional on conj:organic-gb-confinement-toolbox-hypothesis; no new input.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `scrapped` (preserved/merged into `qou-zfm0`). Deferred with parent `qou-zfe4..6` per owner Option B (2027-01-01); benchmark scope & London-dispersion blocker preserved in `qou-zfm0`.
