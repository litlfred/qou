---
# qou-sdx7
$schema: bean/1.0.0
title: 'Typed-in float literals: named empirical inputs or exact values'
status: in-progress
type: task
priority: normal
tags:
    - nonexact-compute
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2026-12-22T20:37:35Z
parent: qou-sdx0
---

1634 typed-in floats (4+ significant digits) in 340 python files, 243 in rust. Heaviest: computations/generate-appendix-table-v2.py (182), generate-appendix-table.py (92), all-elements-knot-table.py (90), witness_regen_classify.py (41), knot-particle-generation.py (40). Each is either an empirical input (CODATA/AME, goes to a labelled input table with its edition) or a derived value (compute it exactly instead of pasting it).

_2026-12-22T20:37:35Z_ — Claimed by Antigravity swarm (Worker 2 — Batch 1 typed-in float literals to named empirical inputs or exact values, branch antigravity/sdx7-literals-batch1-2026-12-22).
