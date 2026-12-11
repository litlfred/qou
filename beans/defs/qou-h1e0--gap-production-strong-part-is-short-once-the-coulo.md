---
# qou-h1e0
$schema: bean/1.0.0
title: 'GAP: production strong part is short once the Coulomb is right (Pb208 needs ~2504 MeV, has 1769)'
status: completed
type: task
priority: normal
created_at: 2026-12-04T06:50:21Z
updated_at: 2026-12-09T14:24:20Z
---

Opened from docs/audits/2026-12-04-binding-error-anatomy.md (owner card 2026-12-04, option B: open derivation work). Production B_pred now uses the corpus Coulomb (coulomb_energy_mev), so the residual is visible. Derive from the corpus; textbook coefficients are comparison only and must not be wired. Probe: computations/probes/binding_error_anatomy/. Related: qou-nvoq (A4 pairing = Delta_lambda chirality sign), qou-mgq3 (magic numbers).

## 2026-12-04 light-band finding (PR #11229)
Light band (A<=16) +17.3% is the asymmetry defect: |N-Z|<=1 rows are -8.2% (underbound), |N-Z|>=2 rows +28.8%. Model isobar slope ~1/3 of needed; like-nucleon edges (0.788 x pn) carry the surplus (post hoc: like=0 gives -4.6%, diagnostic only). Pairing part: odd-odd far rows +62%. Audit docs/audits/2026-12-04-light-band-overbinding.md.

## 2026-12-04 — bulk deficit is per-contact (PR #11260, issue #11259)
Above A=40 the residual is 0.567–0.573 MeV per uncapped FCC contact (2484 rows, preregistered). Volume-like with surface (m_V 3.86, m_S 6.82). Port-capped edges saturate, so production lacks edge surface energy. w/b_pair 0.2486 ≈ 1/4 flagged, not adopted. Open: derive a per-contact weight not consumed by the strand-pair cap (sl_3 web). qou-m1js spectral gap gives no size (scope a).

2026-12-04 (PR #11267, issue #11263): alpha Q over 1051 emitters, exact split with 4He taken exact: median 178 % (B_3d_beta) to 271 % (B_pred). Term-shape reading R2 only 0.05-0.14, so the alpha error is not asymmetry/Coulomb/pairing shaped; it is the four-nucleon separation slope dB/dA, i.e. this strong-deficit gap.

## 2026-12-04 13:50Z — W6 reading, Conditional row (PR #11260)
Bonds on one fundamental port of the 6-port density web (cap min(1,6/deg) on edges; cells keep the strand-pair cap): mean 30.1% → 8.1%, median 6.0%, 2218/2548 within 10%. Light +49% (|N−Z|≥2 +66%, N≈Z +12%), heavy +5.3%. Lean: QOU/Nuclear/BondFundamentalPortConjecture.lean (class BondUsesOneFundamentalPort, no instance) + StrandPairCapHalfBudget.lean (strand-pair rule ≤ 3A/2 = half the density-web budget), both sorry-free. Open: derive which port count a bond uses (do not close on the reading).

Closed post-merge: landed on origin/main in PR #13281 (5e04a8b474d).
