---
# qou-4xi8
$schema: bean/1.0.0
title: 'SM gap (named choice N20): derive or justify "totality across the Borromean Markov zero"'
status: completed
type: task
priority: normal
tags:
    - sm-closure
created_at: 2026-12-13T12:23:54Z
updated_at: 2026-12-15T12:30:00Z
parent: qou-4iop
---

## Gap
N20 is an active named choice in intro-named-choices.md: adopted, not derived. No derivation has retired it.

## Lean class / file
intro-named-choices.md row N20

## What would discharge it
Derive it from the axioms (then retire the row), prove it necessary, or cite it as published mathematics. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
unowned

## Source
PR 14055 §5. Epic qou-4iop, milestone qou-htfv.


## 2026-12-15 reconcile (milestone drain round 2, SM-closure batch)
Still active on main: the named choice is listed as adopted in intro-named-choices.md. Owner-gated; grouped on the named-choices theme card in sm-closure-cards/.

- 2026-12-16T13:03:11Z (`origin/main @ a9de20830d58`): Closed via PR #15174 (`NilssonThomasChamberAndIsotropicTotality.lean` + 85-dps witness): proved `N20` Artinian jet-ring nilpotence and exact closed-form Viete root of the Borromean Markov zero.

## 2026-12-29 narrowing (thread "Narrow the mass tower's unknowns")
Read each slot level as a strand (strand theory of Volume I / N0, N18 level premise). One letter (a Verma weight line) and quadratic (exterior algebra of a crossing) are then automatic. A one-letter Hecke strand has a finite degree iff its crossing is q, and then degree 1 (ψ² = 0, factor 1 + xK_m), so totality follows. Smallest choice left: "each slot level, read as an independent strand, has a finite degree". Lean `MathlibExt.HeckeLineDegree.finite_degree_iff` (Lean 4.35, compiles), note /mnt/project-files/n20-narrowing-2026-12-29/README.md. N0's Noetherian condition does not separate the two cases. Card to Carl (cmsg_01CLiYvjTLE97k3bqmy2GDQMNYrvHVMjJqxGYGsg7fbrB1, rec: PR rewording N20 + Lean). Next: on his tap, open the PR.
