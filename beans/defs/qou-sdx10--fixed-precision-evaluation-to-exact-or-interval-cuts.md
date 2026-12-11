---
# qou-sdx10
$schema: bean/1.0.0
title: 'Fixed-precision evaluation (mp.dps) to exact arithmetic or rational interval cuts'
status: todo
type: task
priority: low
tags:
    - nonexact-compute
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2026-12-04T19:20:00Z
parent: qou-sdx0
---

2451 mp.dps / prec settings in 1915 python files: a value known only to N digits. Where the quantity is algebraic, compute it exactly (sympy / python-flint exact rationals and number fields); where it is transcendental, produce a rational interval with a proved width (a cut). Largest single cluster, so drain by directory: probes, qbeta, deltalambda, substrate.
