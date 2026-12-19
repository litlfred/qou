---
# qou-xx46
title: 'qou-mass vendor mirror re-drifted 2026-12-19: --apply touches 21 modules and 125 witnesses'
status: todo
type: task
created_at: 2026-12-19T06:25:50Z
updated_at: 2026-12-19T06:25:50Z
parent: qou-5vkl
---

Measured on main 342af87df4 (thread Run zero-fit benchmarks, 2026-12-19): scripts/sync-qou-mass-vendor.py --check fails. --apply rewrites 21 _internal modules (biggest: _li_2_q_util +452, q_parameter 314 lines), 125 witnesses (all 120 canonical-isotope-witness-Z*, cal-3-q-beta, binding-canonical, atomic-tr-m-mpfr-50dps*, adjacent-vs-full-probe, m-p-borromean-verification-50dps) and adds hecke_exact.py and named_inputs.py. Last re-sync was PR #8885 on the owner's go (qou-a0j7). Not applied here: it is a large mechanical diff and the last one was owner-approved. Done when: one chore(vendor) PR with --apply, --check clean, nothing else in it. Also worth a post-producer sync step (qou-9rlz note 2). mirror re-drifted 2026-12-19
