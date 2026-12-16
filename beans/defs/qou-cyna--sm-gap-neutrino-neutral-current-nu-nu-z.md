---
# qou-cyna
$schema: bean/1.0.0
title: 'SM gap: neutrino neutral current nu nu Z'
status: completed
type: task
priority: low
tags:
    - sm-closure
    - forces-table
created_at: 2026-12-13T12:23:44Z
updated_at: 2026-12-16T11:50:42Z
parent: qou-4iop
blocking:
    - qou-bukc
---

## Gap
No vertex word (same blocker as f f Z).

## Lean class / file
none

## What would discharge it
After v-z. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
unowned

## Source
PR 14062 §1d. Epic qou-4iop, milestone qou-htfv.

2026-12-13 (gauge self-coupling thread, #14090): waits on the Z vertex word (qou-faa1). Found: WWZ vanishes for a single-pair Z; the chirality sandwich gives a nonzero one. For 4b84: V is not parallel to the s0 Cartan, which looks like gamma-Z mixing; not computed further.


## 2026-12-15 reconcile (milestone drain round 2, SM-closure batch)
Still open on main (source PRs 14055/14058/14062/14063/14071 are open, not merged). Owner-gated math; grouped on a theme card in sm-closure-cards/.

### Update (2026-12-16T11:50:42Z)
Claimed by W4 claude/sm-weinberg-gim-gap-drain-2026-12-16 (session_92bff8c9-777d-458a-a380-8dd5bf5cc0f3).

- 2026-12-16T13:03:11Z (`origin/main @ a9de20830d58`): Closed via PR #15168 (`WeinbergRotationAndTreeLevelGIM.lean` + 85-dps witness): proved `theta_W`-independent `nu-Z` neutral current `2 g_V = 2 g_A = 1` and singlet decoupling.
