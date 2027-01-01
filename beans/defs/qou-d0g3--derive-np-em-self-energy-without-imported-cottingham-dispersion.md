---
# qou-d0g3
$schema: bean/1.0.0
title: "Derive n-p EM self-energy (-0.8854 MeV) from QOU postulates without imported Cloudy-Bag/Cottingham dispersion formula"
status: todo
type: task
priority: high
parent: qou-s028
tags:
  - beta-decay
  - mass
  - derivation-gap
  - conditional-input
  - f-table
created_at: 2026-12-30T13:08:00Z
updated_at: 2026-12-31T15:35:00Z
---

## Conditional / External Input Audit
- **Imported component:** PR `#21754` Track 2 eliminates all external PDG numbers (using only QOU-derived moments/polarizabilities to get `-0.8854 MeV`, `+0.72σ` BMW 2015), but still evaluates the **imported continuum Cottingham + Cloudy-Bag/GLR dispersion integral**.
- **Tracking requirement:** Track as a conditional/external continuum bridge in the F/N table until derived directly from QOU's discrete electromagnetic self-energy operator on the neutron/proton braid states.

## 2026-12-31 — Status Normalized (`open` -> `todo`)
Stage-T2 algebraic transfer/obstruction landed in `#21814` (`d1060a08c1`) and `#21982` (`287a52a502`); kept open (`status: todo`, `fake_retirements = 0`) pending full discrete QOU derivation of n-p EM self-energy.
