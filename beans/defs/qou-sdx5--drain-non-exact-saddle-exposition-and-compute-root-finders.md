---
# qou-sdx5
title: 'Drain non-exact saddle exposition (Lean docs, paper) and compute root finders'
status: todo
type: task
priority: low
tags:
    - saddle-exactness
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2026-12-04T19:20:00Z
parent: qou-sdx0
---

Baseline at introduction: 42 Lean files with saddle docstrings saying numerically / ≈ / measured / truncated (88 lines), 8 paper files stating a saddle with a decimal, 82 compute scripts locating saddles with a root finder (214 calls). Many are values not locations, or probes checking an exact point; each should cite the exact form or say why a number is the right output. First easy one: WhiteheadSaddleClausen says the saddle was validated numerically though whiteheadFunctional_le proves y = π/4. Re-run scripts/saddle-exactness-audit.py --rebaseline after each drain.
