---
# qou-zf5a
$schema: bean/1.0.0
title: Derive a dispersion (London) interaction between molecules
status: scrapped
type: task
priority: normal
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2027-01-01T05:18:00Z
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



## 2026-12-27 06:23Z the trace route does not give dispersion
Proved over a commutative ring: a neutral pair with word σⁿ changes the trace of an outside strand by exactly h²(1+hz−z²)gₙ(h), with no first-order term. Under a stated trace condition on the links, the second-order effect between a neutral body and any other body is proportional to the product of their strand counts. That the exact braid meets this count is checked on eight cases of up to six strands, not proved.
Fails on two points:
(a) The trace rises for q > 1 and n ≥ 0, so Φ₁ rises and the bodies repel.
(b) Only the number of charged strands counts, so neon equals methane, against a measured ratio of 0.16.
Preregistered check: the alkane ratios (4n+1)/5 are within 8%, but the neon control fails, so by the rule fixed beforehand this is not evidence. The C₆ ratios miss the 10% bar from propane on. The test was not blind: the rough alkane values were known.
Remaining: the Coulomb route, which gives α(H) = 9/2 a₀³. It needs (i) additivity of the second-order energy over independent parts, which is algebra and is now being taken, and (ii) the size and gap of a C–H and a C–C bond, which the corpus does not have. (ii) is the real blocker for zf5b, zfe5 and zfe6. One owner card covers four proofs; no PR yet.



## 2026-12-27 06:26Z additivity proved (separate local commit, not on the open card)
Over a commutative ring: if the parts of a body commute, expectations factor over different parts, and each disturbance has zero expectation, then the first-order operators add and the second-order energies add. Between two bodies the energy is a sum over pairs of parts. If bonds are independent parts (an assumption), the alkane polarizability is linear in n, and the energy between two equal chains is quadratic in n, whatever the bond constants are. Not scored, because the measured values had been seen.
Blocked: it needs the size and energy gap of a C–H and a C–C bond from the Coulomb problem, and the corpus has these for hydrogen only. zf5b, zfe5 and zfe6 stay blocked.



## 2026-12-27 10:46Z
Batch 1 is approved and open as litlfred/qou#20527, with the merge manager.



## 2026-12-27 12:55Z
Batch 1 (litlfred/qou#20527) is merged.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `scrapped` (preserved/merged into `qou-zfm0`). Deferred with parent `qou-zfe4..6` per owner Option B (2027-01-01); benchmark scope & London-dispersion blocker preserved in `qou-zfm0`.
