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
updated_at: 2026-12-11T19:20:00Z
parent: qou-zfe1
---

Blocked: no vibrational derivation in the corpus. Observables (HITRAN, gas phase): nu(3nu1 + nu3)/nu3 (about 3.68 vs harmonic 4),
nu1/nu3, nu2/nu1; liquid water absorbs in the red (about 760, 660, 605 nm bands), so it looks blue. First zero-fit step:
the anharmonicity sign. Candidate to preregister: a q-deformed oscillator ladder (see qou-dn2m); with q0 > 1, [n]_q grows
faster than n, which predicts overtones above the harmonic, the opposite sign to what is observed, so this must be settled
before any number is compared. Partial test now: harmonic isotopologue ratio nu(D2O)/nu(H2O) from QOU masses
(Born-Oppenheimer input), expected to miss by the anharmonic few percent.

Preregistration rule: see milestone qou-zfm0.
