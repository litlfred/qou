---
# qou-wkex
$schema: bean/1.0.0
title: 'F26/F27 baselines undercount measured inputs'
status: in-progress
type: bug
priority: high
tags:
    - fit-audit-2026-12-25
    - needs-owner
created_at: 2026-12-25T14:40:00Z
updated_at: 2026-12-26T12:55:00Z
parent: qou-myts
---

Finding of the 2026-12-25 retirement fit audit (docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md (PR pending, branch claude/retirement-fit-audit-2026-12-25)). Audit only: no row was changed; what to do with the row is the owner's call.

At least 4 more probes use IAU GM_sun as gm_sun_si and G via codata(); Planck Omega_b h^2, Omega_c h^2, h, eta_B, N_eff, T0 = 272548/100000 are missed by the regex.

## 2026-12-26 claimed by "Derive the Dirac operator follow-ups" thread
Plan: check each named source (IAU GM_sun, codata("Newtonian constant of gravitation"), Planck Omega_b h^2, Omega_c h^2, h, eta_B, N_eff, T0 = 272548/100000) against the value-based measured-input ratchet (PR #19787, now following witness files) and close the detection gaps there.

## 2026-12-26 result (PR #19787, commit d5fcf869438)
- The value-based measured-input ratchet now sees every source named here when it feeds a model: IAU GM_sun (registry, 45 findings), codata("Newtonian constant of gravitation") (a `_compute_*_summary*` name had hidden the TOV sink; fixed), Planck H0/h, Omega_b h^2, T0 (also as 272548/100000), plus new rows Omega_m, z_star, sigma_8, 100theta_star, PDG BBN eta_10.
- Limits: Omega_c h^2 = 0.1200 and N_eff = 2.99 have too few significant digits to match safely; they are caught only through boundary-dict keys. GM_sun used as r_g = GM_sun/c^2 to print masses in M_sun is an output unit and is not flagged.
- The f27 epoch-free probes hold Planck values in boundary dicts but use them only in comparisons: 0 findings, correctly.
- Close when #19787 merges (it supersedes the regex-based F26/F27 baselines for these sources).
