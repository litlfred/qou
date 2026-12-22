---
# qou-xb2h
$schema: bean/1.0.0
title: 'Q_alpha: why the site-sum Coulomb alpha step overshoots by ~3 MeV (test against charge radii, no fit)'
status: completed
type: task
priority: normal
tags:
    - nuclear
    - bulk-coefficients
created_at: 2026-12-22T09:30:00Z
updated_at: 2026-12-22T11:20:51Z
parent: qou-0uga
---

Claimed 2026-12-22 by thread "Re-derive the bulk binding terms" (session https://claude.ai/code/session_01Qmmkt5Q8PTYuwgBRYErQf3). This is the recommended option on the owner's open card ("Which Q_alpha lead should I chase next?").

Source: computations/probes/bulk_coefficients_derived/RESULTS.md section 14 (D3), on main since PR #14965.
- Going from W to WX, the Coulomb part of Q_alpha changes by +2.84 / +3.83 / +4.28 MeV across the three mass bands, and the 4He model binding adds another +0.98 MeV. Net r_alpha is +2.5 to +3.8 MeV (WXLT, section 15, has Q_alpha at 54 %).
- Along isobars the site-sum Coulomb is right (kappa_C about 0), but along the alpha line it moves about 3 MeV too fast.

Plan: preregister a diagnostic of the site-sum Delta E_C(parent to daughter) against the uniform-ball Delta E_C, with the radius taken from the site sum's own charge radius (coulomb_fcc_site_radii section 1, Y_half against Y4). Nothing fitted, nothing wired.

Done when: the preregistered diagnostic reports which part of the alpha-step Coulomb (direct, exchange, or the radius premise) carries the overshoot.

## Outcome (2026-12-22)
Done in PR 17081 (merged): D4 found the double-counted Coulomb self-energy; the Z² arm takes Q_α from 54.0 to 45.5 %; D5 and D6 point to the volume and surface and to the hinge; the hinge derivation routes fail (RESULTS §23–24). Pairing: PR 17158 (merged), where the on-shell route fails and the light term is no double count.
