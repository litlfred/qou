---
# qou-1v16
$schema: bean/1.0.0
title: Prove S_4 vanishes on concrete H_3 model (HeckeH3Model.lean)
status: completed
type: task
created_at: 2026-11-27T14:54:15Z
updated_at: 2026-12-26T11:34:29Z
parent: qou-yvgk
---

From audit docs/audits/2026-11-27-knot-volume-conjecture.md section 7. PR #9456.

_2026-12-22T10:26:48Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22T10:49:51Z (thread "Drain the open-conjectures backlog lane", https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Done on main. `QOU/StandardModel/HeckeH3StandardPolynomial.lean`, theorem `S4_elem_eq_zero (h : R) (c₁ c₂ c₃ c₄ : Fin 6 → R)`: S₄ vanishes on the span of the six basis elements of the concrete H₃ model, over any commutative ring and any h. Recompiled on main 11ee557d6c: exit 0, axioms [propext, Classical.choice, Quot.sound]. The audit `2026-11-27-knot-volume-conjecture.md` §7 item 4 already says "Done".

## 2026-12-26 closed (stale-bean sweep, thread "Finish misc Lean and guard PRs")

The work is already on main: QOU/StandardModel/HeckeH3StandardPolynomial.lean: S4_elem_eq_zero (line 288), sorry-free, over every commutative ring; recorded in docs/audits/2026-11-27-knot-volume-conjecture.md row 1. (Re-check only: the bean was already closed on the current mount.)
