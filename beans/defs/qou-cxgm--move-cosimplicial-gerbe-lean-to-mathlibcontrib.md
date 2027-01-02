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
updated_at: 2027-01-02T19:27:46Z
parent: qou-tcvs
---

New general Lean belongs in the fork (skill lean-mathlibext-curator, section 2a item 5). PR #22910 adds two general files to qou's MathlibExt instead. After it merges, move them together with the eight older files they build on, and leave import shims, so no page changes:

CosimplicialGerbe, DualNumberMonad (new); CosimplicialTwistedCocycle, CosimplicialIdentities, TangentSimplicial, TangentComonad, TangentHopfAlgebra, AffineGroupPoints, CrossedGroupoidEquivalence, CrossedGroupoidDescent.

MathlibExt.CrossedGroupoid and MathlibExt.HopfAntipodeAntimul are shims already. Not started.

2027-01-02: PR #22910 is merged, so this can start. Also a candidate once it is on main: the first half (section Core) of CompactQuantumMetrics/OqSU2ThermalField.lean, branch claude/thermal-field-2027-01-02. Thread 'Settle the foundations and Bring conjectures'.

2027-01-02: PR #22922 is merged, so section Core of CompactQuantumMetrics/OqSU2ThermalField.lean is on main and can move too. Thread 'Settle the foundations and Bring conjectures'.

2027-01-02: Also MathlibExt.TriangleSmall.triangle_rank_two and CompactQuantumMetrics/MaurerCartanInstanton.lean are general and belong in the fork, once branch claude/thirty-strands-instanton-2027-01-02 is merged. Thread 'Settle the foundations and Bring conjectures'.

2027-01-02: PR #22957 is merged, so triangle_rank_two and CompactQuantumMetrics/MaurerCartanInstanton.lean are on main and can move too. Thread 'Settle the foundations and Bring conjectures'.

2027-01-02: Also to move, once the branch claude/braid-facts-garside-2027-01-02 is merged: MathlibExt/PositiveArtinMonoid.lean, MathlibExt/TorsionFreeOfJoins.lean, HeckeTemperleyLieb/BraidGarside.lean. Thread 'Settle the foundations and Bring conjectures'.

2027-01-02: PR #23009 is merged, so PositiveArtinMonoid.lean, TorsionFreeOfJoins.lean and BraidGarside.lean are on main and can move. Thread 'Settle the foundations and Bring conjectures'.
