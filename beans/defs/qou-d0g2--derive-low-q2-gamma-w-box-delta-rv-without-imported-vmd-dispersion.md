---
# qou-d0g2
$schema: bean/1.0.0
title: "Derive low-Q^2 inner gamma-W box Delta_R^V from QOU postulates without imported VMD/dipole dispersion ansatz"
status: todo
type: task
priority: high
parent: qou-s028
tags:
  - beta-decay
  - derivation-gap
  - conditional-input
  - f-table
created_at: 2026-12-30T13:08:00Z
updated_at: 2026-12-31T15:35:00Z
---

## Conditional / External Input Audit
- **Imported component:** PR `#18905`/`#18907` (wired in `#21754`) obtains $\Delta_R^V = 0.024522$ (Weinberg $V\text{–}A$ $\ln 3$) and $0.024577$ (Reeb dipole $2\ln q_0 + 1$) using QOU scales inside an **imported continuum chiral VMD / dipole $F_3^{(0)}$ dispersion integral**, plus the standard Sirlin outer radiative correction formula.
- **Tracking requirement:** Must be tracked as a conditional/external continuum input in the F/N table until derived from QOU's discrete gauge-braid correlator.
- **Target derivation:** Derive the inner $\gamma W$ axial-vector box coefficient directly from the discrete $U_q(1) \times SU_q(2)$ photon/W braid coupling on the 3-strand nucleon state.

## 2026-12-31 — Status Normalized (`open` -> `todo`)
Stage-T2 algebraic transfer/obstruction landed in `#21814` (`d1060a08c1`) and `#21969` (`55ce4c71ea`); kept open (`status: todo`, `fake_retirements = 0`) pending full discrete QOU derivation of `Delta_R^V`.
