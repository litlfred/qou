---
# qou-zf3b
$schema: bean/1.0.0
title: Isotopologue rotational ratios B(H2)/B(D2), B(H2O)/B(D2O)
status: completed
type: task
priority: normal
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2026-12-19T03:41:38Z
parent: qou-zfe3
---

Predictable now, conditional on Born-Oppenheimer (one potential per isotopologue, stated as a named hypothesis):
B(H2)/B(D2) = mu(D2)/mu(H2) = m_d/m_p up to electron and BO-breakdown terms. QOU supplies m_d/m_p. Measured B_e ratio about
1.9989 vs 1.9985 (atomic masses) to 1.9990 (nuclear masses); the spread is the electron and BO-breakdown terms (about 1e-4), so this tests the molecular input, not the
nuclear masses.

Preregistration rule: see milestone qou-zfm0.


## Result 2026-12-19 (zfm0 drain)
Preregistered and run under BO. RESULT: computations/benchmarks/RESULT_isotopologue_rot_zf3b.md (branch claude/project-thread-847z3v). B(H2)/B(D2): R1 constituent +9.7e-4 (fail, bar 5.45e-4, as predicted); R2 production binding +3.6e-4 (pass, helped by the -48.8 % deuteron binding miss). H2O/D2O A, B, C: all within 0.8 % on both routes (pass, bar 3 %). Closed: preregistered, run, recorded.
