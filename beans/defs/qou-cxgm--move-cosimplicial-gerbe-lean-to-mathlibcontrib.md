---
# qou-cxgm
$schema: bean/1.0.0
title: 'Move the cosimplicial gerbe Lean and what it builds on to MathlibContrib'
status: todo
type: task
priority: normal
tags:
    - lean-hierarchy
created_at: 2027-01-02T15:09:38Z
updated_at: 2027-01-02T15:09:38Z
parent: qou-tcvs
---

New general Lean belongs in the fork (skill lean-mathlibext-curator, section 2a item 5). PR #22910 adds two general files to qou's MathlibExt instead. After it merges, move them together with the eight older files they build on, and leave import shims, so no page changes:

CosimplicialGerbe, DualNumberMonad (new); CosimplicialTwistedCocycle, CosimplicialIdentities, TangentSimplicial, TangentComonad, TangentHopfAlgebra, AffineGroupPoints, CrossedGroupoidEquivalence, CrossedGroupoidDescent.

MathlibExt.CrossedGroupoid and MathlibExt.HopfAntipodeAntimul are shims already. Not started.
