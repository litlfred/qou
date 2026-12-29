---
# qou-3eqp
$schema: bean/1.0.0
title: 'Leitner2005.Thesis DistWeakFamily and DistIntegration fail to build on main'
status: completed
type: bug
priority: high
tags:
    - lean-build
    - stability
parent: qou-aajn
created_at: 2026-12-28T02:10:00Z
updated_at: 2026-12-29T09:40:00Z
---

Found by the lake-cache-refresh run on main 501017e380 (run https://github.com/litlfred/qou/actions/runs/52187016723, job "leitner2005 cache", `lake build` in folio/leitner2005-formal-groups/lean). Both modules merged green in PR 17436 (qou-l629) and PR 17623 / 18178 (qou-n7c8), so something upstream changed since.

Errors, verbatim from the log:
- `Leitner2005/Thesis/DistWeakFamily.lean:341:65: unsolved goals`; `:361:37: Tactic rewrite failed: Did not find an occurrence of the pattern`.
- `Leitner2005/Thesis/DistIntegration.lean:342:0: (deterministic) timeout at isDefEq, maximum number of heartbeats (200000)`; failed `rw` at :351:6 and :384:34; `(kernel) unknown constant Leitner2005.Thesis.DistIntegration.evalMA_qqDelta` at :359:6 and :397:6 (follows from the failed declaration); `typeclass instance problem is stuck` at :703:12.

The Leitner2005 lake cache cannot be seeded until these build.

## Done when

`lake build` (or lean-direct with `-DautoImplicit=false`) of both modules exits 0 on main with no sorryAx, statements unchanged, and the lake-cache-refresh leitner2005 job seeds.

## 2026-12-29 08:2xZ claimed
Claimed by thread "Drain work items on epics" (session_01VQDpPgC7vfZYWKm3GpA2b3). Still failing on main: lake-cache-refresh run 52238607731 (06:20Z Dec 28), same errors plus DistIntegration.lean:703. Fix goes on a branch; Lean merges wait for the 4.35 port.

## 2026-12-29 09:4xZ fixed on main by the Lean 4.35 port
Main 2e4f1e377a (after PR 20482 merged at 08:28Z) builds both modules clean on Lean v4.35.0 / Mathlib 56a0058: the thread compiled the whole local import cone (35 modules: Leitner2005.Thesis.*, QOU.LiftingDescent.*, QOU.GrobnerShirshov.*, MathlibExt.CoproductDescent, MathlibExt.SplayPoisson, TwistedFrobeniusHopf.SplayBialgebra) with `lean --setup` against the mathlib-v4-35-0 and ugb-v4-35-0 caches. DistWeakFamily and DistIntegration exit 0 with no errors and no sorry warnings; statements unchanged. The port's round 60f (d91f980a6b) and later rounds repaired them, so no separate fix branch is needed and the 4.24 work-in-progress fix was dropped. Remaining check: the next lake-cache-refresh run on main should seed the leitner2005 cache; reopen this bean if its leitner2005 job fails.
