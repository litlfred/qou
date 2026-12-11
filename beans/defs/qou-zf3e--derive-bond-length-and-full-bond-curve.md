---
# qou-zf3e
$schema: bean/1.0.0
title: 'Derive a bond length r_e and a full bond curve from QOU'
status: todo
type: task
priority: high
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T21:15:00Z
updated_at: 2026-12-11T21:15:00Z
parent: qou-zfe3
---

Open derivation. Routes R16-R18 and R24-R26 failed; the production Phi_1 carries no length. The scale-balance (Kratzer) reading fixes omega_e x_e/B_e = 3 for every diatomic and fails O1 (observed 2 to 12.6; PR 13584, RESULT_kratzer_zf3c.md); its sign test passes. Needed: a derived length scale and a bond-dependent shape number.

Source: vibrational-ladder handoff (qou-zf3c, PR litlfred/qou#13600, R22 is the current usable ladder for zf1e/zf1f).
Preregistration rule: see milestone qou-zfm0.
