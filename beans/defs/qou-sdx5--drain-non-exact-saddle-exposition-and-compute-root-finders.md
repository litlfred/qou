---
# qou-sdx5
$schema: bean/1.0.0
title: 'Drain non-exact saddle exposition (Lean docs, paper) and compute root finders'
status: in-progress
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

2026-12-04: WhiteheadSaddleClausen now cites the exact critical point instead of 'validated numerically'; FiveTwoEnvelopeInstance's grid decimal gone (sdx2). Saddle Lean baseline 42 → 41 files.
