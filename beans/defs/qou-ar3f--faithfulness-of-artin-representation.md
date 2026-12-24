---
# qou-ar3f
$schema: bean/1.0.0
title: Faithfulness of the Artin representation B_n -> Aut(F_n)
status: completed
type: task
priority: normal
tags:
    - stabilization
created_at: 2026-12-23T00:30:00Z
updated_at: 2026-12-23T20:55:52Z
---

Needed by the drum thread (Borromean 8G result, identifying the closure of (s1 s2^-1)^3).
Queued after qou-ar3n by the thread "Prove the Wulff stiffness limit".

2026-12-23: claimed by the thread "Prove the Wulff stiffness limit" (session_01Qmmkt8B5tfg6onU4LmB8aA).
Route (Birman 1974, Thm 1.9 / Artin combing): U_n = <A_{i,n}> is normal in P_n, P_n = U_n P_{n-1},
U_n acts freely on the last generator, induct on n. Reuse PureBraid.twistGroup_normal,
ker_braidPerm_eq_closure, crossings (branch claude/project-thread-u2h2qw).

2026-12-23 13:45Z: released by the thread "Prove the Wulff stiffness limit" to lane 2 (evening), which has the combing proof half done.


## 2026-12-23, backlog lane 2 (evening)

Taken over from the Wulff stiffness thread, which released it. Proved for every number of strands, axioms propext/Classical.choice/Quot.sound only: `artinRep_injective` (QOU/BraidsAndKnots/ArtinFaithful.lean), `artin_theorem`, `act_eq_iff`, `vertexCubes_isConj`, `belted_isConj_mirror` (QOU/StandardModel/BraidWordEquality.lean). New block prop:artin-faithful-action. Issue #18335. On local branch lane2-uqcentre; needs an owner card, then a PR. Close after merge.


## 2026-12-23, backlog lane 2 (evening)

PR #18497 merged 2026-12-23T20:54Z (merge be7a183cd4). `artinRep_injective` for every number of strands is on main, with block prop:artin-faithful-action. Issue #18335 closed.
