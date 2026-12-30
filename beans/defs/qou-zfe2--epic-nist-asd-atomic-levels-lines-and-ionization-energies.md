---
# qou-zfe2
$schema: bean/1.0.0
title: 'Epic: NIST ASD atomic levels, lines and ionization energies'
status: todo
type: epic
priority: high
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-10v9
targets:
    - 'rem:shell-filling-rule-aufbau-hund'
---

Dataset: NIST ASD (SRD 78), CSV export, per-line uncertainties. Observables: level ratios E/E_h, ionization energies IE/E_h,
intra-species line ratios, ground-state term symbols (exact match count). Predictable now: hydrogen-like gross levels only.
Blocked: multi-electron level energies (no Slater/Coulomb matrix elements in the Hecke model) and the Phi_1 comparisons
behind aufbau/Hund (rem:shell-filling-rule-aufbau-hund says neither is derived).

Preregistration rule (all children): before the first run, commit a preregistration file naming the dimensionless observable, the QOU route and its status (Proved / Conditional / Selected), the dataset and version with record ids, and the pass test (tolerance or sign). Every route that was preregistered is reported; none is chosen by its miss. Measured values live only in comparison scripts and tables, never in Lean or narrative proofs. No fitted parameter beyond CAL-1/2/3.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-zfm0` to nearest legal milestone ancestor `qou-10v9` (`epic` requires a `milestone` parent).
