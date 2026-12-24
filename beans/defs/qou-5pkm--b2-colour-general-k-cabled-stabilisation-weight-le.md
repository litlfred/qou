---
# qou-5pkm
$schema: bean/1.0.0
title: 'B2 colour: general-k cabled stabilisation weight (Lean induction)'
status: completed
type: task
priority: normal
tags:
    - github-issue
    - filed-2026-12-22
created_at: 2026-12-22T11:22:16Z
updated_at: 2026-12-22T16:20:50Z
parent: qou-rtxm
---

Mirrors GitHub issue https://github.com/litlfred/qou/issues/13778 (#13778). Filed 2026-12-22 when the owner chose "File all of them" for open research with no bean. Read the issue for its current state before working; if it is already done, close both with quoted evidence.


## 2026-12-22, backlog lane 2 (evening)

Already on main, checked today at 5e59534c2e. `CableStabilisationWeightGeneral.lean` and `CableSquareNaturality.lean` prove the preregistered statement for every k = r+2 >= 2: `tr_sym_cabL_sym` says tr(y S_A C_k S_B) = symScalar q (k-1) * (z^k q^(k(k-1)) tr(y S_A)), and `tr_cabL_tower_inv` is the inverse word with zinv and qi. I compiled both files (exit 0); `tr_sym_cabL_sym` depends on propext, Classical.choice and Quot.sound only. The controls k = 2 and k = 3 are `tr_cable_two_from_general` and `tr_cable_three_from_general`. One correction to the preregistration, recorded in the file: the scalar of S^2 is the q^2-factorial q^(k(k-1)/2)[k]!, not the balanced [k]!.
