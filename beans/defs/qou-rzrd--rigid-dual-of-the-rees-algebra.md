---
# qou-rzrd
$schema: bean/1.0.0
title: 'Prove Yekutieli–Zhang Thm 6.2(1) for finite algebras over a commutative ring (thm:rees-rigid-dual)'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
created_at: 2026-12-23T14:15:00Z
updated_at: 2026-12-23T17:31:33Z
parent: qou-pcit
---

Issue #18381. Claimed by thread "Complete the universe chapter, blocks A–M", session_01Qmmkt4rWNKiWgFepCMM6CW, branch `claude/rees-rigid-dual`. Replaces nothing in the paper; `QOU/Core/YekutieliZhangReesDualizing.lean` (named hypothesis over an abstract theory) now points to the proved case.

2026-12-23: Lean complete, `QOU.QuantumObservableUniverses.rees_rigid_dual`, standard axioms only. Reusable in `MathlibExt/RigidDual/`: `exists_omega_fibre` (base change of the dual of a finite projective algebra along a quotient), `rees_finite_projective`, `exists_extOneEquiv` (Ext¹ into the dual for modules over Q/δ), `ker_projective_line` (projective dimension one over R[t]), `line_isRigidDualizing`.

## Done when

1. An independent reading passes and the owner has approved the pull request on a card.
2. Merged.

Not covered: algebras that are not finitely generated as modules, and parts 2 and 3 (Auslander and Cohen–Macaulay conditions).

## 2026-12-23 — completed
PR #18421 merged. https://claude.ai/code/session_01Qmmkt4rWNKiWgFepCMM6CW
