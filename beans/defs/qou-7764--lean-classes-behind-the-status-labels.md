---
# qou-7764
$schema: bean/1.0.0
title: 'Lean classes behind the status labels'
status: todo
type: task
priority: high
parent: qou-bukc
created_at: 2026-12-12T12:10:00Z
updated_at: 2026-12-22T16:05:00Z
---

Part of milestone qou-bukc. Missing: a compiled Lean class per Conditional cell so the labels can be checked; the Reading cells (EM) need a statement before a class. Route: follow the conjecture-class pattern (section 3b).

Owner thread: cmsg_011bkBLBMGfXd4kzKFRJBWKuP2KymjvFMVbMkdYFwmjtWE (catalogue thread). Status: todo. PR: https://github.com/litlfred/qou/pull/13815. Table: docs/audits/2026-12-12-forces-and-vertex-operators-catalogue.md (section 0 table).

## 2026-12-19 17:1x claimed (thread "Prove TL normal forms are a basis", cmsg_011bkBLBMGfXd4kzKFRJBWKuJQ1dNuDHJco2LydDP8ChUo)
First step: survey which Conditional cells of the catalogue section 0 table already have a compiled class on main, and which are missing.

## 2026-12-19 survey result, PR 16040 (docs only)
All three Conditional cells already have a compiled class with no instance on main: EM coupling `AlphaEmTwoLoopBlochSchwingerClass`/`FormCPinned`, weak vertex `OneSidedVertexNormalised`/`TwoVertexOneSided`, residual bond `CrossingStrandBondRangeHypothesis` (consistent: `expDecay` over ℝ). PR 16040 names them in the catalogue table. Remaining: the Reading cells (EM force, strong) need a mathematical statement from the owner before a class can exist. Bean stays in-progress until that is decided; it is an owner call, not agent work.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.
