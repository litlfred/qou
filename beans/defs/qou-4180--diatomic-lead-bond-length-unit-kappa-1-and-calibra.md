---
# qou-4180
$schema: bean/1.0.0
title: 'Diatomic lead: bond-length unit kappa_1 and calibration'
status: todo
type: task
priority: normal
created_at: 2026-12-12T17:13:56Z
updated_at: 2026-12-22T11:00:00Z
parent: qou-mib7
---

Single-bond force constant unit has no corpus source (V(c) misses 8.5x); length calibration shares the open U-1 energy unit choice.

Node spacing is in lattice steps; needs the calibrated length per sector. Unit label erratum: Hartree length.

Extra 1/alpha: k=2 is an energy-set length choice (E_h=m v^2), not derived; P/alpha=1.493 vs 3/2 is a labelled observation (chance 2.5%). PR 13868.

Extra 1/alpha: k=2 is an energy-set length choice, not derived; P/alpha=1.493 vs 3/2 labelled observation. Unit erratum: Hartree length.


## 2026-12-13 — Extra 1/alpha
k=2 is an energy-set length choice, not derived; P/alpha=1.493 vs 3/2 is a labelled observation (chance 2.5%).

- 2026-12-22 triage: main has the preregistered kappa_1 unit coincidence test (commit 4f8d7248675, 2026-12-21; docs/audits/diatomic/2026-12-19-kappa1-unit-findings.md). Its findings say: 'Two of 210 candidates fall within 1 percent ... Null mean 0.61 hits, sd 1.42 ... No signal. Scope (a) negative: kappa_1 stays one declared datum'. Still open: a derived energy scale for the molecular sector (U-1).
