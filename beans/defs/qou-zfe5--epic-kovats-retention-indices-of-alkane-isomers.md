---
# qou-zfe5
$schema: bean/1.0.0
title: 'Epic: Kovats retention indices of alkane isomers'
status: scrapped
type: epic
priority: normal
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-zfm0
---

Dataset: NIST WebBook gas-chromatography retention indices (isothermal, squalane / methyl silicone). Observable:
I_x - I_y between isomers (dimensionless; n-alkanes are 100n by definition, so they carry no test). Blocked: retention is a
solute-stationary-phase free energy (dispersion and finite-T partition function); QOU has no intermolecular or solvation
derivation. The organic toolbox gives intramolecular enthalpies only. First possible test: preregistered elution-order signs.

Preregistration rule (all children): before the first run, commit a preregistration file naming the dimensionless observable, the QOU route and its status (Proved / Conditional / Selected), the dataset and version with record ids, and the pass test (tolerance or sign). Every route that was preregistered is reported; none is chosen by its miss. Measured values live only in comparison scripts and tables, never in Lean or narrative proofs. No fitted parameter beyond CAL-1/2/3.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-zfm0` to nearest legal milestone ancestor `qou-10v9` (`epic` requires a `milestone` parent).

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `scrapped` (preserved/merged into `qou-zfm0`). Deferred Kovats alkane retention benchmark + London-dispersion blocker merged into `qou-zfm0` Deferred Benchmarks table per owner Option B (2027-01-01).
