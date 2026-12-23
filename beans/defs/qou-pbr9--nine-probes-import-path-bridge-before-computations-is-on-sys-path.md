---
# qou-pbr9
$schema: bean/1.0.0
title: 'Nine probes import _path_bridge before computations/ is on sys.path, so they exit 1 when run directly'
status: completed
type: bug
priority: normal
created_at: 2026-12-21T22:21:22Z
updated_at: 2026-12-23T04:41:16Z
parent: qou-5vkl
---

Measured on main a2f8728695 (thread "Work the backlog, lane 1 of 3 (evening)"). Each of these dies with `ModuleNotFoundError: No module named '_path_bridge'` when run as `python3 computations/probes/<name>.py`, and exits 0 with `PYTHONPATH=computations`:

b3_candidate_space_enumeration_probe, deuteron_deficit_off_gate_probe, fingerprint_screen_zero_parameter_probe, framework_near_unitary_channel_probe, pairing_delta_overdetermination_probe, pairing_parity_b3_sign_probe, r5full_anchor_gate_divisibility_probe, sixj_recoupling_and_the_third_gate_probe, two_term_structure_degeneracy_probe.

A tenth, forward_vs_average_step/tables, fails with or without it (`codata_constants` not found when run plain).

With the path set, r5full_anchor_gate_divisibility_probe now records a FAILED assertion (computed 5 -> 0) that its committed witness shows as passed. Read that before regenerating it.

## Done when
Each probe runs directly, its witness is regenerated, and the r5full change is explained.

## 2026-12-21T22:28Z (thread "Work the backlog, lane 1 of 3 (evening)")
PR #16971 fixes eight of the nine and regenerates their witnesses (values agree to about 50 digits). Left: r5full_anchor_gate_divisibility_probe. It reads symbolic_ratio from computations/atom-nf-symbolic-D.witness.json, and against the current file the (q+1) exponent in the denominator is no longer 5. Its argument needs re-reading against the current ratio before its import is fixed. forward_vs_average_step/tables also still fails to start.

Measured: the current ratio's denominator factors as 192·q^18·(q²+1)³·(q⁶ − q⁵ + 2q⁴ − 2q³ + 2q² − 2q + 1), numerator 51 terms (committed r5full witness, 2026-09-04: 32·q^1327·(q+1)⁵·(same sextic), 83 terms). The J(6_2) sextic is still in the denominator; the reading "(q+1)^(n−1) is the omitted normalisation" no longer applies as written.

## 2026-12-21T23:55Z (thread "Work the backlog, lane 1 of 3 (evening)")
r5full_anchor_gate_divisibility_probe repaired on a local branch (patch: /mnt/project-files/backlog-lanes-2026-12-20/lane1-r5full.patch); its PR waits until PR #16971 merges. The conclusion holds: J(6_2), read at t = q^±1 or q^±2, does not divide the trace, and is irreducible and coprime to q, q±1, q²+1. The "(q+1)^(n−1) is the omitted normalisation" reading is withdrawn: the trace's denominator is 192·q^23·(q²+1)³. Two assertions were replaced, since the old ones pinned the superseded trace. Still open: forward_vs_average_step/tables does not start.

## 2026-12-22: PR #17241 opened (issue #17240)
Carries the fix described above; handed to the merge steward.

## 2026-12-22
PR #17241 merged with the r5full probe. Still open here: `forward_vs_average_step/tables` does not start.

## 2026-12-23 — claimed (thread "Drain the stability backlog chores")

Taking the remaining item: `computations/probes/forward_vs_average_step/tables.py` does not start.

## 2026-12-23 — last piece in PR #17962

`forward_vs_average_step/tables.py` now starts: the bridge import moved above `codata_constants`, as in the other probes. It runs to exit 0. Its numbers have moved since `tables_out.txt` was written (for example, m_ruled forward/scored mean |err| is 0.59648% now against 0.60781%), so the output is not refreshed; the new run is in /mnt/project-files/milestone-drain-2026-12-22/forward-vs-average-step-tables-2026-12-23.txt. Close once #17962 merges.

## 2026-12-23 — completed

PR #17962 merged 2026-12-23T04:27:02Z as a94b53f5a2: computations/probes/forward_vs_average_step/tables.py runs to exit 0 (import order fixed); tables_out.txt not refreshed because its numbers moved (moved-values procedure).
