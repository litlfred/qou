---
# qou-fst3
$schema: bean/1.0.0
title: Degree-1 symbol equals the linking numbers for every word length (Lean induction)
status: completed
type: task
priority: medium
tags:
    - filtration
    - hecke
created_at: 2026-12-17T13:37:44Z
updated_at: 2026-12-26T11:34:29Z
parent: qou-fst0
---

HeckeWordTransferAllLengths.firstOrder is defined by recursion on letters. Prove for the symmetric-group descent weights that on pure words firstOrder w = sum of lk_ij times the transposition t_ij, for all L (probe T7 checks L <= 8 on three strands). Needs the invariant for non-pure prefixes: firstOrder w = sum over strand pairs of N_uv(w) times delta at perm w with u,v swapped.

## 2026-12-20 claimed
Claimed by thread "Rank tractable gaps in the N-table top hierarchy" (session_01Qmmkt996Mt8ZJtaucmVXuW) for the backlog drain.

Proved on branch claude/fst3-firstorder-linking (HeckeWordFirstOrderLinking.lean: two_mul_coef_swap, two_mul_firstOrder_pure, firstOrder_pure_eq_zero); PR waits on owner card.

2026-12-24: closed after a reread of its conditions on main 6dec31ca1a8 (thread "Clear the stabilization platform chores"); no sorry, axiom or native_decide in the files named (text scan). HeckeWordFirstOrderLinking.two_mul_firstOrder_pure and firstOrder_pure_eq_zero, for words of any length.

## 2026-12-26 closed (stale-bean sweep, thread "Finish misc Lean and guard PRs")

The work is already on main: 2aa61db640: QOU/BraidsAndKnots/HeckeWordFirstOrderLinking.lean (no sorry) proves the degree-1 symbol equals the linking numbers for every word length. (Re-check only: the bean was already closed on the current mount.)
