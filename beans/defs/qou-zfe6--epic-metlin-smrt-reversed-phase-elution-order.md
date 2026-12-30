---
# qou-zfe6
$schema: bean/1.0.0
title: 'Epic: METLIN SMRT reversed-phase elution order'
status: todo
type: epic
priority: low
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-10v9
---

Dataset: METLIN SMRT, about 80k molecules, one C18 protocol (figshare 8038913, cite Domingo-Almenara 2019).
Observable: pairwise elution-order accuracy sign(t_A - t_B). Blocked behind qou-zfe5 plus aqueous solvation and the
hydrophobic effect. Last epic; do not start before zfe5 has a derived retention free energy.

Preregistration rule (all children): before the first run, commit a preregistration file naming the dimensionless observable, the QOU route and its status (Proved / Conditional / Selected), the dataset and version with record ids, and the pass test (tolerance or sign). Every route that was preregistered is reported; none is chosen by its miss. Measured values live only in comparison scripts and tables, never in Lean or narrative proofs. No fitted parameter beyond CAL-1/2/3.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-zfm0` to nearest legal milestone ancestor `qou-10v9` (`epic` requires a `milestone` parent).
