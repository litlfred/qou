---
# qou-zf1d
$schema: bean/1.0.0
title: 'O2 singlet bands: A band, B band, blue liquid oxygen'
status: todo
type: task
priority: normal
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2026-12-19T04:09:56Z
parent: qou-zfe1
---

Blocked: O2 is not built in molecular-construction. Observables: T(b 1Sigma_g+)/T(a 1Delta_g) (one-configuration pi*^2
gives 2; measured about 1.67); A band 762 nm (b <- X, 0-0), B band 688 nm (1-0). Liquid O2 is blue from collision-induced
absorption at about 630 nm = twice the a-state energy. Sign bit: triplet ground state (paramagnetism).

Preregistration rule: see milestone qou-zfm0.


## Note 2026-12-19 (zfm0 drain), not run
Observable, pass bar and the missing input are fixed in computations/benchmarks/PREREGISTRATION_blocked_zfm0.md (commit 5789165b6, branch claude/project-thread-847z3v). Not run: the QOU input named there does not exist yet.

## Narrowed 2026-12-19
See docs/audits/2026-12-19-zfm0-blocked-narrowing.md (branch claude/project-thread-847z3v) for the literature and the narrowed blocker of this bean.

## Run 2026-12-19 (commits feafea1da prereg, then run; branch claude/project-thread-847z3v)
Sign bit: O2 triplet predicted, pass (not blind for O2). Widened count over 16 homonuclear diatomics Li2..Ar2 vs NIST WebBook (Huber-Herzberg): 15/16, miss Si2 (sigma_g' and pi_u near-degenerate). Paired-first control 11/16. RESULT_diatomic_multiplicity_zf1d.md. Open: singlet ratio T(b)/T(a) needs a pi_g exchange integral.


## Triage 2026-12-22 (Bohr thread, https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z), not run
Still blocked: O2 is not built in molecular-construction, so T(b)/T(a) has no QOU input beyond one-configuration 2.
