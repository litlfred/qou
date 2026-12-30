---
# qou-zfe3
$schema: bean/1.0.0
title: 'Epic: HITRAN rovibrational line positions'
status: todo
type: epic
priority: high
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-10v9
---

Dataset: HITRAN2024 via HAPI (registration). Observables: overtone/fundamental ratios, nu1/nu3, nu2/nu1, isotopologue
ratios (D2O/H2O, D2/H2), rotational-constant ratios. Predictable now: isotopologue rotational ratios such as B(H2)/B(D2) from
QOU nucleon and deuteron masses, conditional on the Born-Oppenheimer input that isotopologues share one potential
(an input, to be stated as a hypothesis). Blocked: any vibrational ladder (no vibration derivation in the corpus).

Preregistration rule (all children): before the first run, commit a preregistration file naming the dimensionless observable, the QOU route and its status (Proved / Conditional / Selected), the dataset and version with record ids, and the pass test (tolerance or sign). Every route that was preregistered is reported; none is chosen by its miss. Measured values live only in comparison scripts and tables, never in Lean or narrative proofs. No fitted parameter beyond CAL-1/2/3.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-zfm0` to nearest legal milestone ancestor `qou-10v9` (`epic` requires a `milestone` parent).
