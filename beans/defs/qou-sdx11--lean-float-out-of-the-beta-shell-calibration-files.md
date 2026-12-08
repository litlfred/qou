---
# qou-sdx11
$schema: bean/1.0.0
title: 'Lean Float out of the β-shell calibration files'
status: completed
type: task
priority: normal
tags:
    - nonexact-compute
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2026-12-04T19:20:00Z
parent: qou-sdx0
---

Two Lean files use Float (12 hits): knots-particles-confinement/compound-beta-shell-calibration.lean (7) and mass-theory/sigma-shell-from-beta-chain-derivation.lean (5). Restate over Q or a generic ring; a decimal output becomes a rational bound. Related: qou-9d8p (choice/Float).

2026-12-04 (PR 11456): both blocks restated over any field K; E_0 = 782/1000 exactly. lean-direct green, block JSON-LD up to date; nonexact-compute Lean scope at 0.
