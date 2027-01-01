---
# qou-d0g7
$schema: bean/1.0.0
title: "Derive Delta alpha_had^(5) and alpha_MSbar^{-1}(M_Z) from QOU postulates without imported Kallen-Sabry / VMD-SVZ / 3-loop CKT / DFS OS-to-MSbar formulas"
status: todo
type: task
priority: high
parent: qou-s028
tags:
  - charge
  - alpha-mz
  - derivation-gap
  - conditional-input
  - f-table
created_at: 2026-12-30T13:20:00Z
updated_at: 2026-12-31T15:35:00Z
---

## Conditional / External Input Audit
- **Imported formulas:** PR `#21767` closes $\alpha_{\overline{\mathrm{MS}}}^{-1}(M_Z) = 127.95332$ (`+0.26σ`) using zero external $e^+e^-$ data and only QOU-derived scales, but evaluates **imported continuum QFT formulas**: 2-loop Källén–Sabry leptonic VP, `SU(3)` chiral VMD + SVZ quark-hadron duality thresholds, 3-loop Chetyrkin–Kataev–Tkachov running-QCD dispersion, and Degrassi–Fanchiotti–Sirlin `OS -> MSbar` conversion.
- **Tracking requirement:** Must be explicitly tracked in the F/N table as conditional/external continuum QFT formulas until derived from QOU's discrete gauge-sector vacuum polarization.

## 2026-12-31 — Status Normalized (`open` -> `todo`)
Stage-T2 algebraic transfer/obstruction landed in `#21805`, `#21837`, `#21883` (`9b67e3b244`), and `#21982` (`287a52a502`); kept open (`status: todo`, `fake_retirements = 0`) pending full discrete hadronic VP derivation.
