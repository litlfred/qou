---
# qou-pbr9
$schema: bean/1.0.0
title: 'Nine probes import _path_bridge before computations/ is on sys.path, so they exit 1 when run directly'
status: todo
type: bug
priority: normal
created_at: 2026-12-21T22:21:22Z
updated_at: 2026-12-21T22:21:22Z
parent: qou-5vkl
---

Measured on main a2f8728695 (thread "Work the backlog, lane 1 of 3 (evening)"). Each of these dies with `ModuleNotFoundError: No module named '_path_bridge'` when run as `python3 computations/probes/<name>.py`, and exits 0 with `PYTHONPATH=computations`:

b3_candidate_space_enumeration_probe, deuteron_deficit_off_gate_probe, fingerprint_screen_zero_parameter_probe, framework_near_unitary_channel_probe, pairing_delta_overdetermination_probe, pairing_parity_b3_sign_probe, r5full_anchor_gate_divisibility_probe, sixj_recoupling_and_the_third_gate_probe, two_term_structure_degeneracy_probe.

A tenth, forward_vs_average_step/tables, fails with or without it (`codata_constants` not found when run plain).

With the path set, r5full_anchor_gate_divisibility_probe now records a FAILED assertion (computed 5 -> 0) that its committed witness shows as passed. Read that before regenerating it.

## Done when
Each probe runs directly, its witness is regenerated, and the r5full change is explained.
