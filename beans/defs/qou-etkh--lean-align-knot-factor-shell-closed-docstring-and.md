---
# qou-etkh
$schema: bean/1.0.0
title: 'Lean: align knot_factor_shell_closed docstring and drop unused weight_normalised'
status: completed
type: task
priority: normal
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:46Z
updated_at: 2026-12-15T12:49:56Z
parent: qou-uisz
---

cor:knot-factor-shell-closed now states a_K = w_(n), which is what QOU.BraidKnot.knot_factor_shell_closed proves. The Lean module docstring and theorem docstring still say 'a_K = 1 exactly', and MarkovEquilibrium carries an unused field weight_normalised : β.weight trivialPartition = 1 that would contradict Σ w = 1 with nonzero two-row weights. Update docstrings, remove the field, verify lean-direct.

From the narrative-proof owner-items pass, 2026-11-29.


2026-12-15 (thread File and reconcile unfiled and exposition beans): already fixed on main: the docstrings say w_(n) and there is no weight_normalised field. Nothing left to change.
