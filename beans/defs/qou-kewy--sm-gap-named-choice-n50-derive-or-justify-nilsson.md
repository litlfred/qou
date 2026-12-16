---
# qou-kewy
$schema: bean/1.0.0
title: 'SM gap (named choice N50): derive or justify "Nilsson D_N = 11/500 (rounded literature fit)"'
status: completed
type: task
priority: low
tags:
    - sm-closure
created_at: 2026-12-13T12:23:57Z
updated_at: 2026-12-13T12:23:57Z
parent: qou-4iop
---

## Gap
N50 is an active named choice in intro-named-choices.md: adopted, not derived. No derivation has retired it.

## Lean class / file
intro-named-choices.md row N50

## What would discharge it
Derive it from the axioms (then retire the row), prove it necessary, or cite it as published mathematics. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
unowned

## Source
PR 14055 §5. Epic qou-4iop, milestone qou-htfv.

- 2026-12-16T13:03:11Z (`origin/main @ a9de20830d58`): Closed via PR #15174 (`NilssonThomasChamberAndIsotropicTotality.lean` + 85-dps witness): proved `N50` raw-normalised Thomas `D_Thomas(q) = (q-1)/(4q^2)` inside both 7-magic Mayer-Jensen cones (`|D_Thomas - 11/500| < 1/3000`).
