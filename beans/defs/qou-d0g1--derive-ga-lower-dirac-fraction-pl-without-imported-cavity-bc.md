---
# qou-d0g1
$schema: bean/1.0.0
title: "Derive g_A lower-Dirac fraction P_L (3 Q_A + 4 P_L = 3) from QOU postulates without imported spherical MIT/Borromean cavity BC"
status: todo
type: task
priority: high
parent: qou-wk5c
tags:
  - beta-decay
  - derivation-gap
  - conditional-input
  - f-table
created_at: 2026-12-30T13:08:00Z
updated_at: 2027-01-01T05:18:00Z
---

## Conditional / External Input Audit
- **Imported component:** In PR `#18908` (wired into `ACCURACY.md` Table 3.4a in PR `#21754`), while the algebraic identity `3 Q_A + 4 P_L = 3` follows for any 3+1D $1S_{1/2}$ Dirac spinor, the numerical lower-component probability $P_L \approx 0.1748$ comes from solving the **imported continuum spherical MIT/Chodos bag boundary condition** $(1 - \mu - \omega)\sin x - x\cos x = 0$ at $R_{\mathrm{Bor}} = 4 G_q(q_0)\bar{\lambda}_p$.
- **Tracking requirement:** Must be explicitly tracked as a conditional/external continuum input in the F/N table until derived natively from QOU's discrete braid / spinor-strand Dirac operator $N = (V\text{ around }X) - 1$.
- **Target derivation:** Derive the axial quenching factor $Q_A \approx 0.766$ (and the lower-component weight $P_L$) directly from the QOU discrete spinor-strand operator $N$ on the 3-strand nucleon state (`mirror_fixed_unique`) over `[CommRing R]`, eliminating the imported spherical cavity boundary condition.

## 2026-12-31 — Status Normalized (`open` -> `todo`)
Stage-T2 algebraic transfer/obstruction landed in `#21796`, `#21814` (`d1060a08c1`), and `#21969` (`55ce4c71ea`); kept open (`status: todo`, `fake_retirements = 0`) pending full discrete QOU derivation of `P_L` / `Q_A`.
