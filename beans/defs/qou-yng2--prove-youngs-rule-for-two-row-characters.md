---
# qou-yng2
$schema: bean/1.0.0
title: 'Prove Young''s rule for two-row characters of the symmetric group in Lean'
status: in-progress
type: task
priority: normal
tags:
    - lean-formalisation
    - cited-result
created_at: 2026-12-22T22:15:00Z
updated_at: 2026-12-22T22:55:00Z
parent: qou-fpjy
---

`χ_{(m,k)}(σ) = a_k − a_{k−1}` was cited in `QOU/MassTheory/ClassicalReading3MergeBound.lean` and `NeutralWordOddCycles.lean`.

Proved by thread "Work the backlog, lane 1 of 3 (evening)", branch `claude/stephenson-zhang-growth`: `BraidKnotOctonion/TwoRowYoungRule.lean` (`specht_eq_ker`, `spechtRep_trace_eq_ak`), with the merge bound and the six-strand corollary restated on characters. Needs an owner card.
