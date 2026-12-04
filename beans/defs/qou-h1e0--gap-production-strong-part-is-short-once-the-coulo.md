---
# qou-h1e0
title: 'GAP: production strong part is short once the Coulomb is right (Pb208 needs ~2504 MeV, has 1769)'
status: todo
type: task
created_at: 2026-12-04T06:50:21Z
updated_at: 2026-12-04T06:50:21Z
---

Opened from docs/audits/2026-12-04-binding-error-anatomy.md (owner card 2026-12-04, option B: open derivation work). Production B_pred now uses the corpus Coulomb (coulomb_energy_mev), so the residual is visible. Derive from the corpus; textbook coefficients are comparison only and must not be wired. Probe: computations/probes/binding_error_anatomy/. Related: qou-nvoq (A4 pairing = Delta_lambda chirality sign), qou-mgq3 (magic numbers).

## 2026-12-04 light-band finding (PR #11229)
Light band (A<=16) +17.3% is the asymmetry defect: |N-Z|<=1 rows are -8.2% (underbound), |N-Z|>=2 rows +28.8%. Model isobar slope ~1/3 of needed; like-nucleon edges (0.788 x pn) carry the surplus (post hoc: like=0 gives -4.6%, diagnostic only). Pairing part: odd-odd far rows +62%. Audit docs/audits/2026-12-04-light-band-overbinding.md.
