---
# qou-nxh8
$schema: bean/1.0.0
title: Witness the spectral-decomposition-qvalue-* literals (26) from spectral_decomposition_qvalue_d.py
status: completed
type: task
priority: normal
tags:
    - compute-parity
    - witness
    - unstaffed
created_at: 2026-12-10T20:00:00Z
updated_at: 2026-12-19T16:41:27Z
parent: qou-10v9
---

Opened 2026-12-10 by the compute-parity sibling (owner card 2026-12-10, verbatim "Witnesses for paper-only numbers"; audit `/coord/compute-uncited.md` §4 and §0). Rule: write a witness only from a production producer (`skills/local/witnessed-values.md`); never change a reported value without its witness; a re-run that moves a number in a block goes to a draft PR with before/after.

**Gap.** `predicted-spectra/spectral-decomposition-qvalue-*` carry 26 decimal literals with no witness, template or `:val`.

**Producer candidate.** `computations/spectral_decomposition_qvalue_d.py`.

**Done when.** The producer (≥ 80 dps, no float64) emits a witness carrying each literal, the blocks cite it (template or `computation`), and any literal that disagrees is listed with before/after in a draft PR.

## Round-3 note 2026-12-15

Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Not re-measured this round (needs its own detector run or a full re-run); stays todo. See /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/drains-report.md.



## 2026-12-19 (PR #15771)
The four number-bearing blocks (table1-data, comparison, interpretation, geometric) now cite computations/spectral-decomposition-qvalue-d.witness.json via computation. The witness is fresh (scriptHash 66e3dcf2441a) and every quoted value matches its keyed field, so nothing disagrees. Still open: the producer runs at 70 dps, not the >=80 this bean asks; the blocks quote 5 significant figures. Complete on merge unless the 80-dps clause stands.

2026-12-19 16:41Z: fixed in PR #15771 (merged). Producer fixed and witness regenerated; before/after values are in the PR body.
