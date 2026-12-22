---
# qou-ehr1
$schema: bean/1.0.0
title: 'Prove Ehrhart''s theorem and Ehrhart-Macdonald reciprocity in Lean (Beck-Robins 3.8 and 4.1)'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - cited-result
created_at: 2026-12-22T19:45:00Z
updated_at: 2026-12-22T23:20:24Z
parent: qou-fpjy
---

`EhrhartTheorem` and `EhrhartMacdonaldReciprocity` were cited statements in `QOU/Transcendental/MathlibExt/CitedLatticeCountsReal.lean`, with no proof and no use elsewhere.

Claimed and done 2026-12-22 by thread "Work the backlog, lane 1 of 3 (evening)", branch `claude/ehrhart-theorem-proved`: both are proved for every dimension d, for integral polytopes of full dimension, standard axioms only (`QOU/MathlibExt/EhrhartTheorem.lean`). The one topological step is `QOU/Transcendental/MathlibExt/OpenSetLineEscape.lean`; the combinatorics is in five `MathlibExt` modules.

Not covered: rational (non-integral) polytopes, where the count is a quasipolynomial, and polytopes of lower dimension than the ambient space.

## Done when

The branch is merged.

## Completed 2026-12-22T23:20:24Z

Merged in PR #17611 (thread "Work the backlog, lane 1 of 3 (evening)").
