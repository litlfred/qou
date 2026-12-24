---
# qou-q2xx
$schema: bean/1.0.0
title: 'witnessed-values: hbar_q hardcoded 0.09905 (mass-comparison-table) vs 0.09908 (local-substrate-q-proof); q|_U central value 1.1097 vs 1.10998 across observation blocks — pin to witness (trap-drain obs-b4)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-15T11:28:12Z
updated_at: 2026-12-19T16:41:25Z
parent: qou-9nnz
---


Wave-2 extension — the stale-pin class is SYSTEMATIC: terminal-resolution-cz (hbar 0.09889, muon 207.6 vs 206.8), substrate-from-leptons-intro (1.1097), outro-observations (1.1097), mass-energy-electron-check, mass-energy-equivalence-interpretation (c_q^2 83.2 vs 82.7), julia-hausdorff (c(0.1097)), physics-names-knot-operations (mistyped 50-dps value matching neither pin). Candidate: one sweep re-pinning prose numerics to the proton pin via witnessed values.

SYSTEMIC (q02): stale q0 digit string 1.109978595554181 x43 occurrences corpus-wide — matches neither pin; one sweep replaces with the canonical pin value per block layer.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8388, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## Round-3 note 2026-12-15

Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Re-measured on main: hbar_q 0.09905 still hardcoded in computations/knot-volumes.py and observations/knot-volumes-verification-table2-data.md. Not closed.



## 2026-12-19 (thread Drain witness hygiene beans, PR #15771)
Fixed the knot-volumes hbar_q literal (0.09905, matched neither pin) and the table row 206.7682830 -> 206.7682827 in PR #15771. Wave-2 systemic stale pins (1.1097 literals, the 1.109978595554181 string x43) are still open.

## 2026-12-19 (thread Finish mixing and electroweak PRs, PR #15846)
Wave-2 re-measured on main c8987eabca: the `1.1097` prose literals are gone from folio/**/*.md. There are 47 files with `1.109978595554181`, and all of them are labelled historical records (retired-pin author notes, dated audits, attestations, drain docstrings) except two live sites, which PR #15846 fixes. The first is `computations/q_parameter.sage`, which was labelled CODATA 2022 but held the 2018 ratio and is now 206.7682827. The second is the stale 2026-08-08 note in atomic-lp-stability.ts. Once #15846 merges, nothing live is left; I suggest completing the bean then.

2026-12-19 16:41Z: fixed in PR #15771 (merged). Producer fixed and witness regenerated; before/after values are in the PR body.
