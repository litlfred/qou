---
# qou-xx46
$schema: bean/1.0.0
title: 'qou-mass vendor mirror re-drifted 2026-12-19: --apply touches 21 modules and 125 witnesses'
status: completed
type: task
created_at: 2026-12-19T06:25:50Z
updated_at: 2026-12-22T17:21:13Z
parent: qou-5vkl
---

Measured on main 342af87df4 (thread Run zero-fit benchmarks, 2026-12-19): scripts/sync-qou-mass-vendor.py --check fails. --apply rewrites 21 _internal modules (biggest: _li_2_q_util +452, q_parameter 314 lines), 125 witnesses (all 120 canonical-isotope-witness-Z*, cal-3-q-beta, binding-canonical, atomic-tr-m-mpfr-50dps*, adjacent-vs-full-probe, m-p-borromean-verification-50dps) and adds hecke_exact.py and named_inputs.py. Last re-sync was PR #8885 on the owner's go (qou-a0j7). Not applied here: it is a large mechanical diff and the last one was owner-approved. Done when: one chore(vendor) PR with --apply, --check clean, nothing else in it. Also worth a post-producer sync step (qou-9rlz note 2). mirror re-drifted 2026-12-19

## 2026-12-19 13:15Z measured on main 26f05be493 (thread Drain process and tooling beans)
--apply: 54 modules regenerated, 147 files changed (+42694/-42301), 2 new modules (hecke_exact, named_inputs); --check then clean (54 modules, 26 witness JSON, 122 package-data witness JSON). qou-mass tests: the same 9 of 23 fail before and after the sync (test_p2_integration mass/tr_M asserts), so the sync neither fixes nor breaks them; those 9 are a separate pre-existing defect. PR to follow when this thread's branch frees up (after PR 15798 merges).

## 2026-12-22 — claimed (thread "Clear the stabilization platform chores", lane R5-N4)

PR #17375: vendor re-synced, predict_nucleon("p") returns the proton (was the hydrogen atom), golden values refreshed, 24/24 tests. Complete on merge.

## 2026-12-22 — thread "Clear the stabilization platform chores", lane R5-N4
Done. PR #17375 merged (867a39d5f98).
