---
# e4cz
$schema: bean/1.0.0
title: 'Integration: I14 and I-cal-input aggregate full-corpus re-runs'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-06-21T21:41:08Z
updated_at: 2026-12-22T17:31:08Z
parent: qou-trd0
---

## I14 half ANSWERED 2026-08-21 (PR #5373)

This bean carries the re-scope the watcher queue asked for
(`compute-integration-watcher-queue.json` entry `63a90056cb57`, converted
here). The I14 leg is now measured; the I-cal-input leg is untouched.

**The queue's own note was stale, in the direction of an all-clear.** It read
"scans only 32 files, PROV_MISSING=0, completeness 1.000 ... UNSURE/STALE".
The scan root has since been widened (`(HERE.parent).rglob("*.witness.json")`
walks the whole compute tree), so the audit DOES now produce a full-corpus
figure and the finding is real:

```
total scanned          : 2682
PROV_OK                : 2325
PROV_AUDIT_EXEMPT      :   74
PROV_EXEMPT_NO_READER  :  227
PROV_EXEMPT_ACKNOWLEDGED:   3
PROV_MISSING           :   52   (55 before this PR's drain)
PROV_PARSE_ERROR       :    1
completeness ratio     : 0.980
```

Neither the dashboard's old "26 of 707" nor the local "0 of 32" is the current
number. Do not quote either.

**The committed audit witness was also stale** — 2026-08-01, recording
`total_scanned 2296 / prov_missing 10`. So the class grew 10 -> 55 with nothing
observing it, because the audit is in no gate array and no workflow. Third
instance of the qou-j6gb pattern.

Live tracker for the drain + the wiring decision: bean `qou-7aum`.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## Round-3 note 2026-12-15

Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Not re-measured this round (needs its own detector run or a full re-run); stays todo. See /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/drains-report.md.

## 2026-12-19 — both aggregates re-run on origin/main c8987eabca
**I14 (witness provenance):** PROV_MISSING **168** of 4638 scanned, completeness 0.964. The drain belongs to `qou-7aum`, reopened today (it and `qou-2r42` had been scrapped as duplicates of each other). Full figures are there.
**I-cal-input (calibration over-count):** the queue's "49 over-count" is stale. `canonical_script_input_audit.py` now audits 7109 scripts: 80 three-input canonical (1 via substrate-splitting), **9 use both m_p and m_n**, 22 use Vol_hyp, 6998 use no hadronic input. The committed witness (2026-12-16) already says the same apart from 289 newer no-hadronic scripts. The 9: binding_mass_rung_derivation_probe, branching-qvalue-chain, experimental_constants_codata2022_crosscheck_probe, gap_a4_L1_light_series_probe_perknot_rerun, gap_a4_S_K_additive_probe_perknot_rerun, gap_a4_T4_schur_weyl_icosahedral_probe_perknot_rerun, qbeta_d_frame_factor_above_one_probe, wedderburn_Mi_constructor_test, wedderburn_table_binding_recast. All are probes or tests; whether each m_p+m_n use is a comparison or a real over-count is a per-file call and changes numbers, so it waits on the owner (ask-owner rule).
**The four I9 hardcoded-CODATA items folded in here are resolved on main:** compound_binding_via_differences.py no longer exists; mass_table_l1_full_crosscheck.py, mass_table_ppb.py and tower_isotope_absolute.py all import from codata_constants (registry), with no literals left.
Remaining work in this bean: triage of the 9 over-count scripts only.

## 2026-12-19 triage of the 9 (read-only)
All 9 scripts that use both m_p and m_n do so on the measured side: comparison targets, measured Q_obs, round-trip checks, an empirical inversion, and the registry cross-check. None is an over-count. The I14 drain continues under qou-7aum (PR 15831, 168 → 126).

## 2026-12-22 — closed (thread "Drain the stability backlog chores")

Both halves are settled. Re-measured on main 685a290650 with `computations/audits/canonical_script_input_audit.py`, which audits 7,367 scripts:
- 4-input-mp-and-mn: **9**, the same count the 2026-12-19 read-only triage cleared. All 9 use m_p and m_n on the measured side: comparison targets, measured Q_obs, round-trip checks, an empirical inversion, and a registry cross-check. None is a calibration over-count.
- 3-input canonical: 21 (+1 via substrate splitting). vol-hyp-fitted: 21. The rest are no-hadronic-input or single-input.

The I14 provenance half is a drain with its own live tracker, qou-7aum (PROV_MISSING 168 → 126 in PR 15831). This item asked for the aggregate re-runs and the over-count triage, and both are done. The audit run re-wrote its witness locally; that change was not committed.
