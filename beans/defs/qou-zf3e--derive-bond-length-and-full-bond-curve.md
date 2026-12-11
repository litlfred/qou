---
# qou-zf3e
$schema: bean/1.0.0
title: 'Derive a bond length r_e and a full bond curve from QOU'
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

Open derivation. Routes R16-R18 and R24-R26 failed; the production Phi_1 carries no length. The scale-balance (Kratzer) reading fixes omega_e x_e/B_e = 3 for every diatomic and fails O1 (observed 2 to 12.6; PR 13584, RESULT_kratzer_zf3c.md); its sign test passes. Needed: a derived length scale and a bond-dependent shape number.

Source: vibrational-ladder handoff (qou-zf3c, PR litlfred/qou#13600, R22 is the current usable ladder for zf1e/zf1f).
Preregistration rule: see milestone qou-zfm0.

## Closed: Conditional on PressureGreenCoulomb (2026-12-11)

Closed by Carl's tap "Yes, as Conditional" on card cmsg_01CLiYvjTLE97k3bqmy2GDQM68b29k1uANA276Bn3E9f5n (22:13Z, relayed by the
vibrational-ladder thread). Status is Conditional on the named hypothesis PressureGreenCoulomb, not unconditional.
Evidence: R28 (H2 Born-Oppenheimer ladder from the operator balance), PR litlfred/qou#13600 commit 51d6d5775,
docs/audits/2026-12-11-vibrational-ladder/R28-output.txt: nu1 +0.078 %, omega_e x_e -0.73 %, D0 -0.026 %,
D2 all under 0.05 %, R_e 1.4011 a0, Morse Delta 2.077. R28 replaces R22 as the ladder for zf1e/zf1f.
