---
# qou-tnz5
$schema: bean/1.0.0
title: 'KZ / Drinfeld associator family'
status: in-progress
type: task
priority: high
tags:
    - transcendental
    - strangler

created_at: 2026-12-04T20:40:00Z
updated_at: 2026-12-22T19:00:00Z
parent: qou-tnz0
---

74 modules; rational associator, pentagon/hexagon, Drinfeld/* layer to Core; single T2: KZ holonomy = Φ_KZ (path-ordered exponential as a divided-power tower of log).

Rules: qou-lean-rules §7e. Gate: transcendental-per-theorem. Don't edit other threads' open PRs.

## 2026-12-22T19:00:00Z claimed (thread "Prove Bragg spacing for crystals")

Slicing: Drinfeld/* layer first (Hexagon 18, Duals 13, Braiding 8, Assoc 8, Twist 7, RibbonDH 7, ...), one chain-split per module, names unchanged. Family debt on baseline: 299 over 44 modules.

## 2026-12-22 split attempt

Branch claude/tnz5-kz-1797965854 (624ff62b15): per-theorem splits of Drinfeld Hexagon/Braiding/Twist and KZHolonomy FlatCocycle build (debt 34 -> 5), but the 28 new chain modules carry Matrix uses (net +56 on the matrix-use ratchet, 28 NEW crossings), so not opened as a PR. KZComplex, KohnoTwoPoint, KZHexagon, LocalMonodromy, KZPentagon, KZShift, Duals, KZIntertwine, KohnoAssemblyGL, KohnoWeighted: splitting breaks existing chains or leaves nothing movable. 185 of the family debt is algebraic and needs the Associator restatement (owner card pending).

## 2026-12-22 21:24Z owner chose "Restate laws, move to Core"

Design note: /mnt/project-files/qou-tnz5-associator-restatement/design.md (Route 1: Associator parametrised by the carrier structure K the analytic instance needs; ePi and naturality as fields). Slices 1-4 there. Second card open: move the Drinfeld modules as matrices with a Matrix-rule exception, or rewrite over linear maps.
