---
# qou-pp61
$schema: bean/1.0.0
title: 'Prove the Pimsner–Popa inequality (Theorem 6.1) for finite-dimensional inclusions in Lean'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - cited-result
created_at: 2026-12-22T22:20:00Z
updated_at: 2026-12-22T23:20:24Z
parent: qou-fpjy
---

`PimsnerPopaIneq` (asens-1986-4-19-1-57-0, Theorem 6.1) was a named hypothesis in `QOU/Confinement/PimsnerPopaGap.lean`, asked on every matrix; `E` is only defined on the block-diagonal ones, so it is now asked there.

Claimed and proved 2026-12-22 by thread "Work the backlog, lane 1 of 3 (evening)", branch `claude/berry-esseen-from-cumulants` (with qou-fmn3), in full and over every ordered commutative ring: `MathlibExt.PimsnerPopa.condExp_ge_smul` (the inequality), `MathlibExt.PimsnerPopa.le_of_condExp_ge` (the constant is the best one), `QOU.Confinement.PimsnerPopaTL.pimsnerPopaIneq_TL_iff` for TL6 in TL9 (constant delta^-6). Follows qou-q3rz.

## Completed 2026-12-22T23:20:24Z

Merged in PR #17690 (thread "Work the backlog, lane 1 of 3 (evening)").
