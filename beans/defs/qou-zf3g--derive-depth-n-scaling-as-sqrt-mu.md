---
# qou-zf3g
$schema: bean/1.0.0
title: 'Derive a depth n that scales as sqrt(mu)'
status: completed
type: task
priority: high
tags:
    - zero-fit-benchmarks
    - conditional
created_at: 2026-12-11T21:15:00Z
updated_at: 2026-12-11T22:15:00Z
parent: qou-zfe3
---

Open derivation. R22 needs depth n of about 33.9 for H2, scaling as sqrt(mu D_e)/a for other bonds (the Born-Oppenheimer isotopologue test requires sqrt(mu/m_e)). Counting q-steps gives ln mu instead (R25).

Source: vibrational-ladder handoff (qou-zf3c, PR litlfred/qou#13600, R22 is the current usable ladder for zf1e/zf1f).
Preregistration rule: see milestone qou-zfm0.

## Closed: Conditional on PressureGreenCoulomb (2026-12-11)

Closed by Carl's tap "Yes, as Conditional" on card cmsg_01CLiYvjTLE97k3bqmy2GDQM68b29k1uANA276Bn3E9f5n (22:13Z, relayed by the
vibrational-ladder thread). Status is Conditional on the named hypothesis PressureGreenCoulomb, not unconditional.
Evidence: R28 (H2 Born-Oppenheimer ladder from the operator balance), PR litlfred/qou#13600 commit 51d6d5775,
docs/audits/2026-12-11-vibrational-ladder/R28-output.txt: nu1 +0.078 %, omega_e x_e -0.73 %, D0 -0.026 %,
D2 all under 0.05 %, R_e 1.4011 a0, Morse Delta 2.077. R28 replaces R22 as the ladder for zf1e/zf1f.
