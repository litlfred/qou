---
# qou-wkex
$schema: bean/1.0.0
title: 'F26/F27 baselines undercount measured inputs'
status: todo
type: bug
priority: high
tags:
    - fit-audit-2026-12-25
    - needs-owner
created_at: 2026-12-25T14:40:00Z
updated_at: 2026-12-25T14:40:00Z
parent: qou-myts
---

Finding of the 2026-12-25 retirement fit audit (docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md (PR pending, branch claude/retirement-fit-audit-2026-12-25)). Audit only: no row was changed; what to do with the row is the owner's call.

At least 4 more probes use IAU GM_sun as gm_sun_si and G via codata(); Planck Omega_b h^2, Omega_c h^2, h, eta_B, N_eff, T0 = 272548/100000 are missed by the regex.
