---
# qou-7k0l
$schema: bean/1.0.0
title: 'Exact solutions for the 4 other paper-cited angle producers that use scipy.optimize.minimize'
status: completed
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T05:08:17Z
updated_at: 2026-12-15T12:10:00Z
parent: qou-n72n
---

These producers feed witnesses cited by the molecular-construction blocks (`domain-weight-vsepr-angles`, `symmetric-block-domain-weight`) and use scipy.optimize.minimize (three of them with random restarts):

- `computations/h2o_angle_q2_symmetric_block.py` (minimize)
- `computations/molecular_angle_derive_related.py` (minimize + random restarts)
- `computations/molecular_angle_symmetric_block_general.py` (minimize + random restarts)
- `computations/molecular_braid_angle_table.py` (minimize + random restarts)

Route: reuse `molecular_angle_master_table`'s closed-form routines (`nh3_cubic_c`, `h2o_ab`, `c2h4_psi`) where the molecule matches; otherwise derive the symmetric reduction's stationarity equation and solve with mpmath findroot/polyroots. Two-step SHA re-stamp; before/after table; stop if a rendered value changes.

## Done when

None of the four imports numpy/scipy in its value path; the witnesses are re-stamped.

## 2026-12-15 — reconciled, completed (milestone drain round 2, batch massformula-ntable-exact, https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Done on main: 0e8cc5b302 moves the four producers to the master table's closed forms; none of h2o_angle_q2_symmetric_block, molecular_angle_derive_related, molecular_angle_symmetric_block_general, molecular_braid_angle_table imports numpy or scipy on main 1292118838.
