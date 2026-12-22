---
# qou-zf1e
$schema: bean/1.0.0
title: 'H2O overtones: why water is faintly blue'
status: todo
type: task
priority: high
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2026-12-19T04:02:29Z
parent: qou-zfe1
---

Blocked: no vibrational derivation in the corpus. Observables (HITRAN, gas phase): nu(3nu1 + nu3)/nu3 (about 3.68 vs harmonic 4),
nu1/nu3, nu2/nu1; liquid water absorbs in the red (about 760, 660, 605 nm bands), so it looks blue. First zero-fit step:
the anharmonicity sign. Candidate to preregister: a q-deformed oscillator ladder (see qou-dn2m); with q0 > 1, [n]_q grows
faster than n, which predicts overtones above the harmonic, the opposite sign to what is observed, so this must be settled
before any number is compared. Partial test now: harmonic isotopologue ratio nu(D2O)/nu(H2O) from QOU masses
(Born-Oppenheimer input), expected to miss by the anharmonic few percent.

Preregistration rule: see milestone qou-zfm0.


## Note 2026-12-19 (zfm0 drain), not run
Observable, pass bar and the missing input are fixed in computations/benchmarks/PREREGISTRATION_blocked_zfm0.md (commit 5789165b6, branch claude/project-thread-847z3v). Not run: the QOU input named there does not exist yet.

## Narrowed 2026-12-19
See docs/audits/2026-12-19-zfm0-blocked-narrowing.md (branch claude/project-thread-847z3v) for the literature and the narrowed blocker of this bean.


## Triage 2026-12-22 (Bohr thread, https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z), not run
Still blocked: no vibrational derivation in the corpus; the anharmonicity sign of the q-ladder (qou-dn2m) is unresolved and points the wrong way for q0 > 1.
