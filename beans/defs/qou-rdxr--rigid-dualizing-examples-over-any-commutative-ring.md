---
# qou-rdxr
$schema: bean/1.0.0
title: 'State thm:rigid-dualizing-examples over any commutative ring, with the exact condition'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
created_at: 2026-12-23T15:55:00Z
updated_at: 2026-12-23T17:31:33Z
parent: qou-pcit
---

Issue #18399. Claimed by thread "Complete the universe chapter, blocks A–M", session_01Qmmkt4rWNKiWgFepCMM6CW, branch `claude/rigid-dualizing-exact-condition`, based on `claude/rees-rigid-dual` (qou-rzrd).

2026-12-23: Lean complete. `omega[3]` for `O_q(SU(2))` is a rigid dualizing complex if and only if the algebra has finite injective dimension over the base ring, and the same for the dual of a finite projective algebra. Reusable: `ext_induced_eq_zero_iff` (Ext of an induced module), `koszul_exact₁`, `koszul_exact₂`, `koszul_injective` (the Koszul complex is exact for every module), `injectiveDimension_hopf_iff`, `omega_isRigidDualizing_iff`.

## Done when

1. An independent reading passes and the owner has approved the pull request on a card.
2. Merged.

## 2026-12-23 — completed
PR #18421 merged. https://claude.ai/code/session_01Qmmkt4rWNKiWgFepCMM6CW
