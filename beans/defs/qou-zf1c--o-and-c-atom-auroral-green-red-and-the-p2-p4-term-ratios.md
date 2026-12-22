---
# qou-zf1c
$schema: bean/1.0.0
title: 'O and C atom: auroral green/red and the p2/p4 term ratios'
status: todo
type: task
priority: high
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2026-12-19T13:53:33Z
parent: qou-zfe1
---

Blocked on multi-electron Coulomb matrix elements (Slater integrals) in the Hecke/braid model. Observables:
R = (E(1S) - E(1D)) / (E(1D) - E(3P)) for C (2p2) and O (2p4): one-configuration theory gives 3/2 for both; NIST ASD gives about
1.12 (C) and 1.13 (O). O lines: 557.7 nm green (1S0 -> 1D2), 630.0 / 636.4 nm red (1D2 -> 3P). Also the 3P fine-structure
ordering (normal for C, inverted for O: a sign bit) and interval ratio (Lande 2). Predictable structurally now: p2 <-> p4
particle-hole symmetry, test R(C)/R(O) = 1 at one-configuration level.

Preregistration rule: see milestone qou-zfm0.


## Result 2026-12-19 (zfm0 drain, not blind), bean stays open
RESULT: computations/benchmarks/RESULT_p_shell_ratio_zf1c.md (branch claude/project-thread-847z3v). One configuration: R(C)/R(O) = 1 vs 0.9929 (pass) but R +33 % (fail). Route Z: R within 5 % (pass) but ratio 0.938 (fail). O3 fine-structure ordering has no route. Still blocked on multi-electron Coulomb matrix elements.

## 2026-12-19 O3 route (PR 15791)
computations/probes/p_shell_fs_sign/: hole sign gives A = +zeta/2 (C) and -zeta/2 (O); with zeta > 0 (zeta_sign_dirac, conditional on H1' of PR 15896) the C term is normal and the O term inverted, matching NIST. Lande ratio 2 vs 1.646 / 2.303 (not blind, inside 25 %). R ratio still blocked on Slater integrals; bean stays open.


## Triage 2026-12-22 (Bohr thread, https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z), not run
Still blocked: no multi-electron Coulomb matrix elements (Slater integrals F^k, G^k) in the Hecke/braid model, so R = (E(1S)-E(1D))/(E(1D)-E(3P)) has no QOU prediction beyond one-configuration 3/2. Nothing new on main since 2026-12-19.
