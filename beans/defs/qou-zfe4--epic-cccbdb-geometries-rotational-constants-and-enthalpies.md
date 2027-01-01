---
# qou-zfe4
$schema: bean/1.0.0
title: 'Epic: CCCBDB geometries, rotational constants and enthalpies'
status: scrapped
type: epic
priority: normal
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-zfm0
targets:
    - 'rem:h2-bond-length-interpretation'
---

Dataset: NIST CCCBDB (SRD 101). Extends ACCURACY Table 3.3b (angles of CH4, CO2, NH3, H2O, C2H4, H2S) to every CCCBDB
AXnEm molecule, and the organic toolbox enthalpies (Conditional) to the CCCBDB enthalpy list. Observables: angles, bond-length
ratios, Delta_f H / E_h ratios. Open: the H2S sp3 / pure-p switch is Selected; bond lengths are not predicted (only
rem:h2-bond-length-interpretation).

Preregistration rule (all children): before the first run, commit a preregistration file naming the dimensionless observable, the QOU route and its status (Proved / Conditional / Selected), the dataset and version with record ids, and the pass test (tolerance or sign). Every route that was preregistered is reported; none is chosen by its miss. Measured values live only in comparison scripts and tables, never in Lean or narrative proofs. No fitted parameter beyond CAL-1/2/3.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-zfm0` to nearest legal milestone ancestor `qou-10v9` (`epic` requires a `milestone` parent).

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `scrapped` (preserved/merged into `qou-zfm0`). Deferred CCCBDB benchmark scope merged into `qou-zfm0` Deferred Benchmarks table per owner Option B (2027-01-01); `qou-zfe1..3` stay open.
