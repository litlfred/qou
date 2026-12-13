---
# qou-r127
title: 'SM gap: replace the empirical hypothesis 127 < invAEM in sm_orderedRing_rg_threshold_obstructions'
status: in-progress
type: task
priority: high
tags:
    - sm-closure
created_at: 2026-12-13T12:23:37Z
updated_at: 2026-12-13T12:29:18Z
parent: qou-4iop
---

## Gap
The lemma carries 127 < 1/alpha_EM as a hypothesis, a bound taken from the measured value, inside a proof statement.

## Lean class / file
lemma sm_orderedRing_rg_threshold_obstructions (StandardModel/)

## What would discharge it
Replace it with a structural hypothesis or derive the bound; keep the measured comparison out of the proof. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
unowned

## Source
PR 14065 audit, item 4. Epic qou-4iop, milestone qou-htfv.


2026-12-13: re-id'd from qou-ar4v, which collided with an existing bean (W1 route 3). The old qou-ar4v is restored to todo.
