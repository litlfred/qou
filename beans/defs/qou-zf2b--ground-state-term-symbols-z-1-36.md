---
# qou-zf2b
title: Ground-state term symbols Z = 1..36
status: todo
type: task
priority: normal
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2026-12-19T04:02:27Z
parent: qou-zfe2
---

Blocked on the two Phi_1 comparisons of rem:shell-filling-rule-aufbau-hund. Observable: exact match count of predicted
ground terms vs NIST ASD (discrete, zero-fit). Includes the Hund third-rule sign (inverted multiplets past half filling).

Preregistration rule: see milestone qou-zfm0.


## Note 2026-12-19 (zfm0 drain), not run
Observable, pass bar and the missing input are fixed in computations/benchmarks/PREREGISTRATION_blocked_zfm0.md (commit 5789165b6, branch claude/project-thread-847z3v). Not run: the QOU input named there does not exist yet.

## Run 2026-12-19 (branch claude/project-thread-847z3v)
Preregistered route M+H1 (Madelung order as Selected input, Hund 1 Conditional on conj:shell-filling-pairing-gap). Ground 2S+1 matches NIST ASD for 35/36 atoms Z=1..36 (miss Cr), configurations 34/36 (Cr, Cu). Paired-first control gives 20/36. L and J have no route. RESULT_ground_multiplicity_zf2b.md. Stays open: the two Phi_1 comparisons are not derived.
