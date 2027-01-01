---
# qou-zfe1
$schema: bean/1.0.0
title: 'Epic: colours of H, H2O, O/O2 and C from zero-fit spectra'
status: in-progress
type: epic
priority: critical
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-zfm0
---

First epic of qou-zfm0. Question: do QOU's predicted visible lines and bands match the colours of hydrogen, water,
oxygen and carbon? Colour itself depends on source conditions, so each child scores a dimensionless line or band ratio
that fixes the colour, plus the absolute wavelength where the scale is Conditional.
Predictable now: hydrogen Balmer (qou-zf1a). Blocked: fine structure and line strengths (zf1b), O and C atom terms (zf1c),
O2 singlet bands (zf1d), H2O overtones (zf1e), C2 Swan bands (zf1f).

Preregistration rule (all children): before the first run, commit a preregistration file naming the dimensionless observable, the QOU route and its status (Proved / Conditional / Selected), the dataset and version with record ids, and the pass test (tolerance or sign). Every route that was preregistered is reported; none is chosen by its miss. Measured values live only in comparison scripts and tables, never in Lean or narrative proofs. No fitted parameter beyond CAL-1/2/3.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-zfm0` to nearest legal milestone ancestor `qou-10v9` (`epic` requires a `milestone` parent).

Claimed by Swarm-1 (2026-12-31 15:29Z)
