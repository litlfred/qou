---
# qou-jaj4
$schema: bean/1.0.0
title: 'GAP: units survey remaining gaps - step length in metres (M3) and charge unit (M5)'
status: in-progress
type: task
priority: normal
created_at: 2026-12-13T11:13:14Z
updated_at: 2026-12-22T11:20:23Z
parent: qou-0uga
targets:
    - 'prop:calibration-lengths'
    - 'prop:no-free-scale'
---

Follow-up to issue #13840 / PR #13841 (merged) and PR #13891. Audit docs/audits/2026-12-12-units-and-scale-factors-survey.md sections 2, 6-10. Open: M3 metre value of the q-length unit (chart factor), M5 charge unit |Q| = q*hbar_q^2 (no defining block found; unverified). Scope (a), Conditional, no empirical input in proofs. Owner thread: Peel apart units and scaling factors.

2026-12-13: audit section 11 pushed on PR 13891. M5 charge unit = recorded scope-(b) no-go (facet capacitor rescaling), free datum. M3 = U-1 energy choice again; open.

## 2026-12-22 — M3 answered in part by prop:calibration-lengths (PR 14249, merged 2026-12-14)
Corpus-first check (thread "Find open derivations the length scale closes", https://claude.ai/code/project/chan_01H9cBvdoT3vcjHkS7QAyTqg?thread=cmsg_01H9cBvdoT3vcjHkS7QAyTqgCvJrPWRLBAuNwt7puBLHLm). prop:calibration-lengths (Lean QOU/FluidDynamics/CalibrationLengths.lean) proves the three calibrations give two length units, lambda_C and lambda-bar_pi, and that the Cal_q length is L_beta = f_beta(q) lambda_C with f_beta = 2q^3(q^2+1)/((q+1)(q^4+1)). prop:no-free-scale proves one residual unit, fixed by Cal_e. So the "metre value of the q-length unit" is lambda_C times a rational function of q, not a separate chart factor. Still open: which pure number (the U-1 step-energy choice, M1). No content change made; scope (a).
